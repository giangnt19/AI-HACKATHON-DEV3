-- task6 T6-1: EA positions snapshot JSON + timestamp for reconciliation
ALTER TABLE trading_journal.bots
    ADD COLUMN IF NOT EXISTS agent_last_positions_json TEXT;

ALTER TABLE trading_journal.bots
    ADD COLUMN IF NOT EXISTS agent_last_positions_at TIMESTAMP;

-- task6 T6-5: expected entry (decision) vs fill price
ALTER TABLE trading_journal.bot_agent_execution_trace
    ADD COLUMN IF NOT EXISTS expected_entry_price DOUBLE PRECISION;

-- task6 T6-4: idempotent execution events (event_id from EA)
CREATE TABLE IF NOT EXISTS trading_journal.bot_agent_execution_event_dedup (
    dedup_key VARCHAR(256) PRIMARY KEY,
    bot_id VARCHAR(64) NOT NULL,
    trace_id VARCHAR(128),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_bot_agent_event_dedup_bot_created
    ON trading_journal.bot_agent_execution_event_dedup (bot_id, created_at);

COMMENT ON COLUMN trading_journal.bots.agent_last_positions_json IS 'Last positions[] JSON from bridge (T6-1 reconcile)';
COMMENT ON TABLE trading_journal.bot_agent_execution_event_dedup IS 'Unique event_id per bot — skip duplicate FILLED/CLOSED (T6-4)';
