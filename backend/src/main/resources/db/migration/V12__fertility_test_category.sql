INSERT INTO diagnostic_test_categories (test_id, category)
SELECT id, 'Fertility'
FROM diagnostic_tests
WHERE slug = 'beta-hcg';
