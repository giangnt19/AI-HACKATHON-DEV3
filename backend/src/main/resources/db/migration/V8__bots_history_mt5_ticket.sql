-- Link history row to MT5 position for Result/P/L when position closes
ALTER TABLE bots_history ADD COLUMN IF NOT EXISTS mt5_ticket BIGINT;
CREATE INDEX IF NOT EXISTS idx_bots_history_bot_mt5 ON bots_history(bot_id, mt5_ticket);
