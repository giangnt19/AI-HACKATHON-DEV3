-- Ingest NEW_BAR từ bridge (EA): dedupe theo (bot_id, symbol, timeframe, bar_open_time)
CREATE TABLE IF NOT EXISTS bot_agent_market_bars (
    id BIGSERIAL PRIMARY KEY,
    user_id UUID NOT NULL,
    bot_id UUID NOT NULL REFERENCES bots(id) ON DELETE CASCADE,
    symbol VARCHAR(32) NOT NULL,
    timeframe VARCHAR(10) NOT NULL,
    bar_open_time TIMESTAMP NOT NULL,
    o_open NUMERIC(18, 8) NOT NULL,
    o_high NUMERIC(18, 8) NOT NULL,
    o_low NUMERIC(18, 8) NOT NULL,
    o_close NUMERIC(18, 8) NOT NULL,
    spread_points INTEGER,
    bid NUMERIC(18, 8),
    ask NUMERIC(18, 8),
    ingest_trace_id VARCHAR(128),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_bot_agent_market_bar UNIQUE (bot_id, symbol, timeframe, bar_open_time)
);

CREATE INDEX IF NOT EXISTS idx_bot_agent_market_bars_lookup
    ON bot_agent_market_bars (bot_id, timeframe, bar_open_time DESC);
