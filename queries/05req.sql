--2. Средние запросы
-- 5) По состоянию на 1 декабря 2026 года 12:00+3 вывести список всех не возращенных выдач
-- с указанием номера читательского билета, ФИО читателя, названия и автора книги,
-- оформившего сотрудника, плановой даты возврата и количеством полных дней просрочки.
-- Отсортировать по убыванию дней просрочки

SELECT
    l.loan_id,
    r.card_number,
    r.full_name AS reader_name,
    b.title AS book_title,
    b.author_name,
    e.full_name AS employee_name,
    ld.due_at,
    EXTRACT(DAY FROM (TIMESTAMPTZ '2026-12-01 12:00:00+03' - ld.due_at))::integer AS overdue_days
FROM public.loan AS l
JOIN public.loan_details AS ld ON ld.loan_id = l.loan_id
JOIN public.reader AS r ON r.reader_id = l.reader_id
JOIN public.book AS b ON b.book_id = l.book_id
JOIN public.employee AS e ON e.employee_id = l.employee_id
WHERE ld.returned_at IS NULL AND ld.due_at < TIMESTAMPTZ '2026-12-01 12:00:00+03'
ORDER BY overdue_days DESC;
