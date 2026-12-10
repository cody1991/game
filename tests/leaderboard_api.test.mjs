import test from 'node:test';
import assert from 'node:assert/strict';
import pg from 'pg';
import netlifyHandler, { processRequest as handler, validateScore } from '../netlify/functions/leaderboard.mjs';

const valid = { player_id: 'a'.repeat(32), secret: 'b'.repeat(64), run_id: 'c'.repeat(32), nickname: '小冒险家', duration_seconds: 130, kills: 57, hero: '芽芽' };
const request = body => new Request('http://localhost/api/leaderboard', { method: 'POST', headers: { 'content-type': 'application/json' }, body: JSON.stringify(body) });
test('validates identifiers, nicknames, scores and heroes', () => {
  assert.ok(validateScore(valid));
  for (const bad of [{ duration_seconds: -1 }, { kills: 1.2 }, { hero: '不存在' }, { secret: 'x' }, { nickname: 'a'.repeat(17) }, { nickname: '\u0000' }]) assert.equal(validateScore({ ...valid, ...bad }), null);
});

test('leaderboard passes only a valid player ID for self highlighting', async () => {
  const seen = [];
  const db = () => ({ query: async (_sql, params) => { seen.push(params); return { rows: [{ nickname: '玩家', is_self: params[0] === valid.player_id }] }; } });
  const own = await (await handler(new Request(`http://localhost/api/leaderboard?player_id=${valid.player_id}`), db)).json();
  const invalid = await (await handler(new Request('http://localhost/api/leaderboard?player_id=invalid'), db)).json();
  assert.equal(own.entries[0].is_self, true);
  assert.equal(invalid.entries[0].is_self, false);
  assert.deepEqual(seen, [[valid.player_id], ['']]);
});

test('Postgres: identity isolation, idempotent retry, best run per player, sorted ranking', { skip: !process.env.TEST_DATABASE_URL }, async () => {
  const pool = new pg.Pool({ connectionString: process.env.TEST_DATABASE_URL });
  try {
    await pool.query('TRUNCATE runs, players');
    const db = () => pool;
    assert.equal((await handler(request(valid), db)).status, 200);
    const oldUrl = process.env.DATABASE_URL;
    process.env.DATABASE_URL = process.env.TEST_DATABASE_URL;
    assert.equal((await netlifyHandler(request(valid), { deploy: { context: 'production' } })).status, 200);
    if (oldUrl === undefined) delete process.env.DATABASE_URL; else process.env.DATABASE_URL = oldUrl;
    assert.equal((await handler(request(valid), db)).status, 200);
    assert.equal(Number((await pool.query('SELECT count(*) AS n FROM runs')).rows[0].n), 1);
    assert.equal((await handler(request({ ...valid, secret: 'e'.repeat(64), nickname: '冒名', run_id: 'd'.repeat(32) }), db)).status, 403);
    assert.equal((await handler(request({ ...valid, run_id: 'd'.repeat(32), duration_seconds: 260 }), db)).status, 200);
    assert.equal((await handler(request({ ...valid, player_id: '1'.repeat(32), secret: '2'.repeat(64), run_id: '3'.repeat(32), duration_seconds: 300, nickname: '第二位' }), db)).status, 200);
    const result = await (await handler(new Request('http://localhost/api/leaderboard'), db)).json();
    assert.deepEqual(result.entries.map(x => [x.nickname, x.duration_seconds]), [['第二位', 300], ['小冒险家', 260]]);
    assert.equal((await handler(request({ ...valid, duration_seconds: 0 }), db)).status, 400);
  } finally { await pool.end(); }
});
