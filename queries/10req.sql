--3. Сложные запросы
-- 10) Оценить нагрузку сотрудников библиотеки за всё время:
-- вывести ФИО, должность, число оформленных выдач, сколько из них сейчас на руках,
-- количество продлений срока по этим выдачам и долю сотрудника в общих выдачах.
-- Отсортировать по убыванию числа оформленных выдач.

WITH employee_stats AS (
    SELECT
        e.employee_id,
        e.full_name,
        e.position_title,
        COUNT(DISTINCT l.loan_id) AS loans_issued,
        COUNT(DISTINCT l.loan_id) FILTER (
            WHERE ld.returned_at IS NULL
        ) AS active_loans,
        COUNT(le.extension_id) AS extensions_count
    FROM public.employee AS e
    LEFT JOIN public.loan AS l
        ON l.employee_id = e.employee_id
    LEFT JOIN public.loan_details AS ld
        ON ld.loan_id = l.loan_id
    LEFT JOIN public.loan_extension AS le
        ON le.loan_id = l.loan_id
    GROUP BY
        e.employee_id,
        e.full_name,
        e.position_title
)
SELECT
    full_name,
    position_title,
    loans_issued,
    active_loans,
    extensions_count,
    ROUND(100.0 * loans_issued / NULLIF(SUM(loans_issued) OVER (), 0),1)
	AS share_of_all_loans_pct
FROM employee_stats
ORDER BY
    loans_issued DESC,
    full_name ASC;


