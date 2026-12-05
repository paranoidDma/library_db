--План запроса №2
EXPLAIN ANALYZE
SELECT
    book_id,
    isbn,
    title,
    author_name,
    published_year,
    total_copies
FROM public.book
WHERE genre = 'novel'
  AND total_copies >= 3
ORDER BY published_year ASC;