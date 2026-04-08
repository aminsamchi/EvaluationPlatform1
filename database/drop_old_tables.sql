-- ===================================================================
-- DROP OLD TABLES WITH INCORRECT SCHEMA
-- Run this FIRST in pgAdmin on database: governance_db
-- Then restart the Spring Boot backend to recreate tables with correct schema
-- ===================================================================

-- Drop tables in correct order (respecting foreign keys)
DROP TABLE IF EXISTS criteria CASCADE;
DROP TABLE IF EXISTS practices CASCADE;
DROP TABLE IF EXISTS principles CASCADE;
DROP TABLE IF EXISTS good_practices CASCADE;

-- Also drop old sequences if they exist
DROP SEQUENCE IF EXISTS criteria_criterion_id_seq CASCADE;
DROP SEQUENCE IF EXISTS practices_practice_id_seq CASCADE;
DROP SEQUENCE IF EXISTS principles_principle_id_seq CASCADE;

SELECT 'Old tables dropped. Restart backend to recreate with correct schema.' as message;