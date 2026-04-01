-- Bot-agent: last known state per trace_id (publish + bridge/EA events) for polling / UI
CREATE TABLE IF NOT EXISTS bot_agent_execution_trace (
    trace_id VARCHAR(128) NOT NULL PRIMARY KEY,
    trade_id VARCHAR(255) NOT NULL DEFAULT '',
    bot_id VARCHAR(128) NOT NULL DEFAULT '',
    user_id VARCHAR(128) NOT NULL DEFAULT '',
    status VARCHAR(32) NOT NULL,
    detail TEXT,
    symbol VARCHAR(64),
    price DOUBLE PRECISION,
    position_ticket BIGINT,
    ws_sessions INTEGER,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_bot_agent_trace_trade_id ON bot_agent_execution_trace(trade_id);
CREATE INDEX IF NOT EXISTS idx_bot_agent_trace_updated_at ON bot_agent_execution_trace(updated_at);
