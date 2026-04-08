-- Run in pgAdmin Query Tool on database governance_db (or your DB name)
-- Safe to run multiple times on PostgreSQL 9.1+

ALTER TABLE criteria ADD COLUMN IF NOT EXISTS evidence_text TEXT;
ALTER TABLE criteria ADD COLUMN IF NOT EXISTS reference_text TEXT;
