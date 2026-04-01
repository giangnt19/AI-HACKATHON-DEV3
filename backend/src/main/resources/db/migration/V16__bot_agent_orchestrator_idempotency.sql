-- Decision log per trace (gate pipeline JSON)
ALTER TABLE bot_agent_execution_trace
    ADD COLUMN IF NOT EXISTS gate_decisions TEXT;

COMMENT ON COLUMN bot_agent_execution_trace.gate_decisions IS 'JSON array: gate, result, reason, optional value/threshold';

-- Idempotency: one successful publish per user+bot+trade_id (TTL cleanup optional)
CREATE TABLE IF NOT EXISTS bot_agent_command_idempotency (
    idempotency_key VARCHAR(384) NOT NULL PRIMARY KEY,
    trace_id      VARCHAR(128) NOT NULL,
    created_at    TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_bot_agent_idem_created_at ON bot_agent_command_idempotency (created_at);
