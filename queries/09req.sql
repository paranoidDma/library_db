--3. Сложные запросы
--9)Определить рейтинг востребованности книг внутри каждого жанра:
-- для каждой книги вывести её жанр, название, автора, количество выдач,
-- ранг книги по популярности внутри своего жанра,
-- суммарное число выдач по всему жанру и долю книги в выдачах своего жанра в процентах.
-- Отсортировать по жанру, рангу внутри жанра. 
	
WITH book_stats AS (
    SELECT
        b.book_id,
        b.genre,
        b.title,
        b.author_name,
        COUNT(l.loan_id) AS loans_count
    FROM public.book AS b
    LEFT JOIN public.loan AS l ON l.book_id = b.book_id
    GROUP BY
        b.book_id,
        b.genre,
        b.title,
        b.author_name
)
SELECT
    genre,
    DENSE_RANK() OVER (PARTITION BY genre ORDER BY loans_count DESC) AS genre_rank,
    title,
    author_name,
    loans_count,
    SUM(loans_count) OVER (PARTITION BY genre) AS genre_total_loans,
    ROUND(100.0 * loans_count / NULLIF(SUM(loans_count) OVER (PARTITION BY genre), 0),1) AS genre_share_percent
FROM book_stats
ORDER BY
    genre ASC,
    genre_rank ASC;
    