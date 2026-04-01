-- Bot Trade: bots table per user (strategy, risk, execution config as JSON text)
CREATE TABLE IF NOT EXISTS bots (
    id UUID PRIMARY KEY,
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    name VARCHAR(255) NOT NULL,
    status VARCHAR(32) NOT NULL DEFAULT 'stopped',
    symbol VARCHAR(64) NOT NULL DEFAULT 'XAUUSD',
    strategy_config TEXT,
    risk_config TEXT,
    execution_config TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_bots_user_id ON bots(user_id);
