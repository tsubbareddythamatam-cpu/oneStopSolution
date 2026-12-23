INSERT INTO diagnostic_test_categories (test_id, category)
SELECT id, 'Vitamins'
FROM diagnostic_tests
WHERE slug = 'vitamin-d-total-d2-d3';
