-- Lưu loại lệnh (BUY/SELL/...) lúc dispatch để /events FILLED có thể ghi bots_history khi bridge không còn meta (restart).
ALTER TABLE trading_journal.bot_agent_execution_trace
    ADD COLUMN IF NOT EXISTS command_type VARCHAR(20);

COMMENT ON COLUMN trading_journal.bot_agent_execution_trace.command_type IS 'Tu command.type luc publish (BUY, SELL, CLOSE, ...)';
