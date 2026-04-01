-- Chặn vào SELL khi nến bull mạnh / BUY khi bear mạnh (theo user Settings → run_config Python)
ALTER TABLE users ADD COLUMN IF NOT EXISTS bot_trade_block_counter_candle BOOLEAN DEFAULT TRUE;
COMMENT ON COLUMN users.bot_trade_block_counter_candle IS 'true = block counter-momentum candle; false = allow (aggressive). Default true.';
