-- User-level default: max spread (pips) allowed for bot trade when bot's risk_config has no maxSpreadPips
ALTER TABLE users ADD COLUMN IF NOT EXISTS bot_trade_max_spread_pips INTEGER;

COMMENT ON COLUMN users.bot_trade_max_spread_pips IS 'Default max spread (pips) for bot trade; used when bot risk_config has no maxSpreadPips (e.g. 200 for XAUUSD)';
