--3. Сложные запросы
-- 10)По состоянию на 1 декабря 12:00+03 определить текущую доступность библиотеки: 
-- для каждой книги вывести её название, автора, общее число экземпляров в библиотеке, 
-- количество экземпляров на руках у читателей на указанный момент, 
-- количество доступных в библиотеке экземпляров, а также дату и ФИО читателя
-- последней оформленной выдачи этой. 
-- Отсортировать по возрастанию числа доступных экземпляров и по названию книги

SELECT
    b.book_id,
    b.title,
    b.author_name,
    b.total_copies,
    COUNT(active_l.loan_id) AS copies_on_loan,
    (b.total_copies - COUNT(active_l.loan_id)) AS available_copies,
    last_loan.issued_at AS last_issued_at,
    last_loan.reader_name AS last_reader_name
FROM public.book AS b
LEFT JOIN public.loan AS active_l ON active_l.book_id = b.book_id
   AND active_l.issued_at <= TIMESTAMPTZ '2026-12-01 12:00:00+03'
   AND (
       active_l.returned_at IS NULL
       OR active_l.returned_at > TIMESTAMPTZ '2026-12-01 12:00:00+03')
LEFT JOIN LATERAL (
    SELECT
        l.issued_at,
        r.full_name AS reader_name
    FROM public.loan AS l
    JOIN public.reader AS r ON r.reader_id = l.reader_id
    WHERE l.book_id = b.book_id
    ORDER BY l.issued_at DESC, l.loan_id DESC
    LIMIT 1
) AS last_loan
    ON true
GROUP BY
    b.book_id,
    b.title,
    b.author_name,
    b.total_copies,
    last_loan.issued_at,
    last_loan.reader_name
ORDER BY
    available_copies ASC,
    b.title ASC;


