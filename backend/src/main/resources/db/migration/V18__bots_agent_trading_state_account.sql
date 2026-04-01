-- Bot-agent Phase 1: persisted trading gate + optional live account snapshot for equity-based risk
ALTER TABLE trading_journal.bots
    ADD COLUMN IF NOT EXISTS agent_trading_state VARCHAR(32) NOT NULL DEFAULT 'RUNNING';

ALTER TABLE trading_journal.bots
    ADD COLUMN IF NOT EXISTS agent_last_balance DOUBLE PRECISION;

ALTER TABLE trading_journal.bots
    ADD COLUMN IF NOT EXISTS agent_last_equity DOUBLE PRECISION;

ALTER TABLE trading_journal.bots
    ADD COLUMN IF NOT EXISTS agent_last_floating DOUBLE PRECISION;

ALTER TABLE trading_journal.bots
    ADD COLUMN IF NOT EXISTS agent_last_account_at TIMESTAMP;

ALTER TABLE trading_journal.bots
    ADD COLUMN IF NOT EXISTS agent_equity_peak DOUBLE PRECISION;

ALTER TABLE trading_journal.bots
    ADD COLUMN IF NOT EXISTS agent_day_start_equity DOUBLE PRECISION;

ALTER TABLE trading_journal.bots
    ADD COLUMN IF NOT EXISTS agent_account_day_key VARCHAR(32);

COMMENT ON COLUMN trading_journal.bots.agent_trading_state IS 'RUNNING | STOPPED | BLOCKED_BY_RISK — orchestrator rejects publish unless RUNNING';
COMMENT ON COLUMN trading_journal.bots.agent_equity_peak IS 'Peak live equity from account snapshots (for drawdown % vs floating)';
COMMENT ON COLUMN trading_journal.bots.agent_day_start_equity IS 'Equity at start of trading day (Asia/Ho_Chi_Minh) for daily loss on live account';
