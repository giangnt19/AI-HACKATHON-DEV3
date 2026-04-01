-- Add display currency for P&L (e.g. USD, EUR, VND). Default USD.
ALTER TABLE trading_journal.users ADD COLUMN IF NOT EXISTS currency VARCHAR(10) DEFAULT 'USD';
