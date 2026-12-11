--2. Средние запросы
-- 6) Для каждого сотрудника библиотеки вывести его идентификатор, ФИО, должность,
-- общее количество оформленных выдач и дату последней выдачи(включая сотрудников, которые
-- не оформили ни одной выдачи).Отсортировать по убыванию числа выдач
SELECT
    e.employee_id,
    e.full_name,
    e.position_title,
    COUNT(l.loan_id) AS total_loans,
    MAX(ld.issued_at) AS last_issued_at
FROM public.employee AS e
LEFT JOIN public.loan AS l ON l.employee_id = e.employee_id
LEFT JOIN public.loan_details AS ld ON ld.loan_id = l.loan_id
GROUP BY
    e.employee_id,
    e.full_name,
    e.position_title
ORDER BY total_loans DESC;
