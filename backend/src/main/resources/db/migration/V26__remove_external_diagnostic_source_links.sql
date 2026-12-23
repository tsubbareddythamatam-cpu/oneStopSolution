ALTER TABLE diagnostic_tests ALTER COLUMN source_url DROP NOT NULL;

UPDATE diagnostic_tests
SET source_url = NULL
WHERE source_url IS NOT NULL;
