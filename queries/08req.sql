--3. Сложные запросы
-- 8)По состоянию на 1 декабря 12:00+03 сформировать профиль дисциплины читателей: для
-- каждого читателя, у которого была хотя бы одна выдача, вывести номер читательского билета, ФИО,
-- статус блокировки, общее число выдач и их разбивку по категориям: возвращено в срок, возвращено
-- с опозданием, просрочено и не возвращено, находится на руках в пределах срока. Отсортировать
-- по убыванию просроченных невозвращённых книг, затем по убыванию возвратов с опозданием.
WITH reader_loans AS (
    SELECT
        r.reader_id,
        r.card_number,
        r.full_name,
        r.is_blocked,
        COUNT(l.loan_id) AS total_loans,
        COUNT(l.loan_id) FILTER (
            WHERE ld.returned_at IS NOT NULL AND ld.returned_at <= ld.due_at
        ) AS returned_on_time,
        COUNT(l.loan_id) FILTER (
            WHERE ld.returned_at IS NOT NULL AND ld.returned_at > ld.due_at
        ) AS returned_late,
        COUNT(l.loan_id) FILTER (
            WHERE ld.returned_at IS NULL AND ld.due_at < TIMESTAMPTZ '2026-12-01 12:00:00+03'
        ) AS active_overdue,
        COUNT(l.loan_id) FILTER (
            WHERE ld.returned_at IS NULL AND ld.due_at >= TIMESTAMPTZ '2026-12-01 12:00:00+03'
        ) AS active_in_time
    FROM public.reader AS r
    JOIN public.loan AS l ON l.reader_id = r.reader_id
    LEFT JOIN public.loan_details AS ld ON ld.loan_id = l.loan_id
    GROUP BY
        r.reader_id,
        r.card_number,
        r.full_name,
        r.is_blocked
    HAVING COUNT(l.loan_id) >= 1
)
SELECT
    card_number,
    full_name,
    is_blocked,
    total_loans,
    returned_on_time,
    returned_late,
    active_overdue,
    active_in_time
FROM reader_loans
ORDER BY
    active_overdue DESC,
    returned_late DESC;
