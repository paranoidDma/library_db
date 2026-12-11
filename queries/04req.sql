--1. Простые запросы
-- 4) По состоянию на 1 декабря 2026 года 12:00+03 вывести список идентификаторов
-- ещё не возвращённых выдач, срок возврата по которым уже прошёл,
-- отсортировав по сроку возврата по возрастанию

SELECT loan_id, issued_at, due_at FROM public.loan_details
WHERE returned_at IS NULL AND due_at < TIMESTAMPTZ '2026-12-01 12:00:00+03'
ORDER BY due_at ASC;
