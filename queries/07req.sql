--2. Средние запросы
-- 7)Определить востребованность жанров: для каждого жанра вывести общее количество наименований книг,
-- суммарное количество экземпляров и общее количество выдач за все время, оставив только те жанры,
-- по которым было оформлено не менее 3 выдач. Отсортировать по убыванию количества выдач
SELECT
    b.genre,
    COUNT(DISTINCT b.book_id) AS books,
    SUM(b.total_copies) AS total_copies_sum,
    COALESCE(SUM(lc.loans_per_book), 0) AS loans_count
FROM public.book AS b
LEFT JOIN (
    SELECT
        book_id, COUNT(*) AS loans_per_book FROM public.loan
    GROUP BY book_id
) AS lc ON lc.book_id = b.book_id
GROUP BY b.genre
HAVING COALESCE(SUM(lc.loans_per_book), 0) >= 3
ORDER BY loans_count DESC;
