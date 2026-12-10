CREATE TABLE IF NOT EXISTS players (
  id CHAR(32) PRIMARY KEY,
  secret_hash CHAR(64) NOT NULL,
  nickname VARCHAR(24) NOT NULL,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE IF NOT EXISTS runs (
  id CHAR(32) PRIMARY KEY,
  player_id CHAR(32) NOT NULL REFERENCES players(id),
  duration_seconds INTEGER NOT NULL CHECK (duration_seconds BETWEEN 1 AND 86400),
  kills INTEGER NOT NULL CHECK (kills BETWEEN 0 AND 1000000),
  hero VARCHAR(40) NOT NULL,
  finished_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS runs_player_duration_idx ON runs (player_id, duration_seconds DESC, finished_at ASC);
