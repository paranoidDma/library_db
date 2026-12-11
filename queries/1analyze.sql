-- План запроса №1
EXPLAIN ANALYZE
SELECT
    loan_id,
    issued_at,
    due_at
FROM public.loan_details
WHERE returned_at IS NULL
  AND due_at < TIMESTAMPTZ '2026-12-01 12:00:00+03'
ORDER BY due_at ASC;
