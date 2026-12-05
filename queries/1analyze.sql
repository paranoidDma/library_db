--План запроса №1
EXPLAIN ANALYZE
SELECT
    loan_id,
    book_id,
    reader_id,
    employee_id,
    issued_at,
    due_at
FROM public.loan
WHERE returned_at IS NULL
  AND due_at < TIMESTAMPTZ '2026-12-01 12:00:00+03'
ORDER BY due_at ASC, loan_id ASC;
