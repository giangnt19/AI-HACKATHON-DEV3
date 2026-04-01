-- Simplify user_history to only track: who (user_id/role), when (created_at), and browser + IP.

DROP INDEX IF EXISTS idx_user_history_status_code;

ALTER TABLE user_history
    DROP COLUMN IF EXISTS method,
    DROP COLUMN IF EXISTS path,
    DROP COLUMN IF EXISTS query_string,
    DROP COLUMN IF EXISTS status_code,
    DROP COLUMN IF EXISTS success,
    DROP COLUMN IF EXISTS user_agent,
    DROP COLUMN IF EXISTS duration_ms;

ALTER TABLE user_history
    ADD COLUMN IF NOT EXISTS browser VARCHAR(32) NOT NULL DEFAULT 'Unknown';

