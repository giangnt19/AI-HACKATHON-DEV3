-- Toi da 1 lenh auto / bar / bot (Java engine) — truoc khi publish
CREATE TABLE IF NOT EXISTS bot_agent_engine_bar_lock (
    bot_id UUID NOT NULL REFERENCES bots(id) ON DELETE CASCADE,
    bar_open_time TIMESTAMP NOT NULL,
    signal_side VARCHAR(4) NOT NULL,
    trace_id VARCHAR(128),
    trade_id VARCHAR(64),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (bot_id, bar_open_time)
);
