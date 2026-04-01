-- Bot Trade: decision + market snapshot history (debug, analytics, AI explain)
CREATE TABLE IF NOT EXISTS bots_history (
    id BIGSERIAL PRIMARY KEY,

    -- Bot info
    bot_id UUID NOT NULL REFERENCES bots(id) ON DELETE CASCADE,
    bot_name VARCHAR(100),
    pair VARCHAR(20),

    -- Time
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    session VARCHAR(20),

    -- Market snapshot
    price NUMERIC(18, 5),
    spread NUMERIC(12, 2),
    volatility VARCHAR(20),
    market_type VARCHAR(20),
    market_phase VARCHAR(50),

    -- Indicators
    ema20 NUMERIC(18, 5),
    ema50 NUMERIC(18, 5),
    rsi NUMERIC(8, 2),
    atr NUMERIC(18, 5),
    adx NUMERIC(8, 2),

    -- Candle signal
    last_candle VARCHAR(50),

    -- Structure
    trend VARCHAR(20),
    structure VARCHAR(50),
    liquidity_above NUMERIC(18, 5),
    liquidity_below NUMERIC(18, 5),

    -- Key levels
    resistance NUMERIC(18, 5),
    support NUMERIC(18, 5),
    distance_to_resistance NUMERIC(18, 5),
    distance_to_support NUMERIC(18, 5),

    -- Setup
    detected_setup VARCHAR(50),
    setup_state VARCHAR(20),

    -- Decision
    decision VARCHAR(20) NOT NULL,
    reason TEXT,

    -- Filters (boolean for fast query)
    spread_block BOOLEAN,
    news_block BOOLEAN,
    rsi_ok BOOLEAN,
    volatility_ok BOOLEAN,
    session_ok BOOLEAN,
    adx_ok BOOLEAN,

    -- Trade execution
    entry_price NUMERIC(18, 5),
    stop_loss NUMERIC(18, 5),
    take_profit NUMERIC(18, 5),
    rr NUMERIC(8, 2),
    risk_percent NUMERIC(8, 2),

    -- Result (update when trade closed)
    result VARCHAR(20),
    profit NUMERIC(18, 2),
    closed_at TIMESTAMP,

    -- Full context for ML/AI/backtest
    raw_data JSONB
);

CREATE INDEX IF NOT EXISTS idx_bots_history_bot_id ON bots_history(bot_id);
CREATE INDEX IF NOT EXISTS idx_bots_history_created_at ON bots_history(created_at);
CREATE INDEX IF NOT EXISTS idx_bots_history_decision ON bots_history(decision);
CREATE INDEX IF NOT EXISTS idx_bots_history_spread_block ON bots_history(spread_block) WHERE spread_block = true;
CREATE INDEX IF NOT EXISTS idx_bots_history_session_ok ON bots_history(session_ok) WHERE session_ok = false;
