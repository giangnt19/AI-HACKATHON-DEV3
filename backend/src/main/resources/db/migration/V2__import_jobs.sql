-- Import jobs history (filename, status, counts, duplicates)
CREATE TABLE IF NOT EXISTS import_jobs (
    id UUID PRIMARY KEY,
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    filename VARCHAR(512) NOT NULL,
    status VARCHAR(20) NOT NULL,
    total_rows INTEGER,
    processed_rows INTEGER,
    imported_count INTEGER,
    duplicate_count INTEGER,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMPTZ
);
CREATE INDEX IF NOT EXISTS idx_import_jobs_user_created ON import_jobs(user_id, created_at);
