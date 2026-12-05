--1. Простые запросы
--3)Вывести список сотрудников с должностью librarian или senior librarian, 
--принятых на работу до 2025-01-01, отсортировав по дате приёма на работу по убыванию
SELECT employee_id, full_name, position_title, email, hired_at FROM public.employee
WHERE position_title IN ('librarian', 'senior librarian') AND hired_at < DATE '2025-01-01'
ORDER BY hired_at DESC;
