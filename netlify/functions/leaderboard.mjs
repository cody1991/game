import { createHash } from 'node:crypto';
import { getConnectionString } from '@netlify/database';
import pg from 'pg';

let pool;
function database() {
  const connectionString = process.env.DATABASE_URL || getConnectionString();
  if (!connectionString) throw new Error('database unavailable');
  pool ??= new pg.Pool({ connectionString, max: 2 });
  return pool;
}
const json = (data, status = 200) => Response.json(data, { status, headers: { 'Cache-Control': 'no-store' } });
const idPattern = /^[a-f0-9]{32}$/;
const secretPattern = /^[a-f0-9]{64}$/;
const heroes = new Set(['岚灯', '森果', '霜尺', '锈团', '砂钉', '蘑蘑', '小尾', '芽芽']);

export function validateScore(body) {
  if (!body || typeof body !== 'object' || Array.isArray(body)) return null;
  const { player_id, secret, run_id, nickname, duration_seconds, kills, hero } = body;
  if (typeof player_id !== 'string' || !idPattern.test(player_id) || typeof secret !== 'string' || !secretPattern.test(secret) || typeof run_id !== 'string' || !idPattern.test(run_id)) return null;
  if (typeof nickname !== 'string' || !nickname.trim() || [...nickname.trim()].length > 16 || /[\p{Cc}\p{Cf}]/u.test(nickname)) return null;
  if (!Number.isInteger(duration_seconds) || duration_seconds < 1 || duration_seconds > 86400 || !Number.isInteger(kills) || kills < 0 || kills > 1000000 || !heroes.has(hero)) return null;
  return { player_id, run_id, nickname: nickname.trim(), duration_seconds, kills, hero, secret_hash: createHash('sha256').update(secret).digest('hex') };
}

export async function processRequest(request, getDatabase = database) {
  try {
    if (request.method === 'GET') {
      const playerId = new URL(request.url).searchParams.get('player_id') || '';
      const { rows } = await getDatabase().query(`SELECT p.nickname, best.duration_seconds, best.kills, best.hero, best.finished_at,
          (p.id = $1) AS is_self
        FROM players p JOIN LATERAL (SELECT duration_seconds, kills, hero, finished_at FROM runs
          WHERE player_id = p.id ORDER BY duration_seconds DESC, finished_at ASC LIMIT 1) best ON true
        ORDER BY best.duration_seconds DESC, best.finished_at ASC LIMIT 20`, [idPattern.test(playerId) ? playerId : '']);
      return json({ entries: rows });
    }
    if (request.method !== 'POST') return json({ error: 'method_not_allowed' }, 405);
    if (Number(request.headers.get('content-length') || 0) > 4096) return json({ error: 'invalid_request' }, 400);
    const chunks = [];
    let size = 0;
    if (request.body) {
      for await (const chunk of request.body) {
        size += chunk.byteLength;
        if (size > 4096) return json({ error: 'invalid_request' }, 400);
        chunks.push(chunk);
      }
    }
    const raw = Buffer.concat(chunks).toString('utf8');
    let body;
    try { body = JSON.parse(raw); } catch { return json({ error: 'invalid_request' }, 400); }
    const score = validateScore(body);
    if (!score) return json({ error: 'invalid_request' }, 400);
    const client = await getDatabase().connect();
    try {
      await client.query('BEGIN');
      const player = await client.query(`INSERT INTO players (id, secret_hash, nickname) VALUES ($1, $2, $3)
        ON CONFLICT (id) DO UPDATE SET nickname = EXCLUDED.nickname, updated_at = now()
        WHERE players.secret_hash = EXCLUDED.secret_hash RETURNING id`, [score.player_id, score.secret_hash, score.nickname]);
      if (player.rowCount !== 1) { await client.query('ROLLBACK'); return json({ error: 'invalid_identity' }, 403); }
      await client.query(`INSERT INTO runs (id, player_id, duration_seconds, kills, hero)
        VALUES ($1, $2, $3, $4, $5) ON CONFLICT (id) DO NOTHING`, [score.run_id, score.player_id, score.duration_seconds, score.kills, score.hero]);
      await client.query('COMMIT');
      return json({ ok: true });
    } catch (err) {
      await client.query('ROLLBACK');
      throw err;
    } finally { client.release(); }
  } catch (err) {
    console.error('leaderboard request failed:', err.message);
    return json({ error: 'service_unavailable' }, 503);
  }
}
export default function netlifyHandler(request) {
  return processRequest(request);
}
export const config = { path: '/api/leaderboard', method: ['GET', 'POST'] };
