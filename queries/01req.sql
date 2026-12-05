--1. Простые запросы

--1) Вывести список книг жанра novel с количеством экземпляров не менее 3,
-- отсортировав по году издания
SELECT book_id, isbn, title, author_name, total_copies, published_year FROM public.book
WHERE genre = 'novel' AND total_copies >= 3 ORDER BY published_year ASC;