INSERT INTO diagnostic_test_categories (test_id, category)
SELECT id, 'Lungs'
FROM diagnostic_tests
WHERE slug IN ('gbm','packed-cell-volume-pcv-hematocrit-hct')
AND NOT EXISTS (
  SELECT 1 FROM diagnostic_test_categories existing
  WHERE existing.test_id = diagnostic_tests.id AND existing.category = 'Lungs'
);
