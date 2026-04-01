-- Add user role + access audit history

ALTER TABLE users
    ADD COLUMN IF NOT EXISTS role VARCHAR(10) NOT NULL DEFAULT 'USER';

CREATE TABLE IF NOT EXISTS user_history (
    id UUID PRIMARY KEY,
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    user_role VARCHAR(10) NOT NULL,

    method VARCHAR(8) NOT NULL,
    path TEXT NOT NULL,
    query_string TEXT,

    status_code INTEGER NOT NULL,
    success BOOLEAN NOT NULL,

    client_ip VARCHAR(64),
    user_agent VARCHAR(512),
    duration_ms BIGINT,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_user_history_user_created_at
    ON user_history (user_id, created_at);

CREATE INDEX IF NOT EXISTS idx_user_history_status_code
    ON user_history (status_code);

