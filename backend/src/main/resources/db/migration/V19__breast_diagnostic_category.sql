INSERT INTO diagnostic_test_categories (test_id, category)
SELECT id, 'Breast'
FROM diagnostic_tests
WHERE slug IN (
  'bone-marrow-reporting',
  'cll-clpd-advanced-panel',
  'cll-clpd-basic-panel',
  'flow-cytometry-cd20-count',
  'kappa-lambda-light-chains-cytoplasmic-flowcytometry',
  'kappa-lambda-light-chains-surface-flowcytometry'
);
