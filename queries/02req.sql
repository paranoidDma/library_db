--1. Простые запросы
--2)Вывести список всех незаблокированных читателей,
--зарегистрированных в 2026 году, упорядочив их по дате регистрации и ФИО
SELECT reader_id, card_number, full_name, email, registered_at FROM public.reader
WHERE is_blocked = false AND registered_at >= DATE '2026-01-01' 
AND registered_at < DATE '2027-01-01' ORDER BY registered_at ASC, full_name ASC;