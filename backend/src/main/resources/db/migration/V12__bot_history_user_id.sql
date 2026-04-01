ALTER TABLE trading_journal.bots_history
    ADD COLUMN IF NOT EXISTS user_id UUID;

ALTER TABLE trading_journal.bots_market_history
    ADD COLUMN IF NOT EXISTS user_id UUID;

CREATE INDEX IF NOT EXISTS idx_bots_history_user_id
    ON trading_journal.bots_history (user_id);

CREATE INDEX IF NOT EXISTS idx_bots_market_history_user_id
    ON trading_journal.bots_market_history (user_id);

-- Backfill user_id from existing bot rows when possible.
UPDATE trading_journal.bots_history h
SET user_id = b.user_id
FROM trading_journal.bots b
WHERE h.user_id IS NULL
  AND h.bot_id = b.id;

UPDATE trading_journal.bots_market_history m
SET user_id = b.user_id
FROM trading_journal.bots b
WHERE m.user_id IS NULL
  AND m.bot_id = b.id;
