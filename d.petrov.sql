--
-- PostgreSQL database dump
--

\restrict LDsRoL36hJQgpBFlkxwKqhGZbUFKj9RAxBrFHVlnkGL3rgtOhf9aqbnATvahf3R

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE IF EXISTS "d.petrov";
--
-- Name: d.petrov; Type: DATABASE; Schema: -; Owner: -
--

CREATE DATABASE "d.petrov" WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'Russian_Russia.1251';


\unrestrict LDsRoL36hJQgpBFlkxwKqhGZbUFKj9RAxBrFHVlnkGL3rgtOhf9aqbnATvahf3R
\connect "d.petrov"
\restrict LDsRoL36hJQgpBFlkxwKqhGZbUFKj9RAxBrFHVlnkGL3rgtOhf9aqbnATvahf3R

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: book; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.book (
    book_id bigint NOT NULL,
    isbn text NOT NULL,
    title text NOT NULL,
    author_name text NOT NULL,
    genre text NOT NULL,
    published_year smallint NOT NULL,
    total_copies smallint NOT NULL,
    CONSTRAINT ck_book_author_not_blank CHECK ((btrim(author_name) <> ''::text)),
    CONSTRAINT ck_book_genre_not_blank CHECK ((btrim(genre) <> ''::text)),
    CONSTRAINT ck_book_isbn_not_blank CHECK ((btrim(isbn) <> ''::text)),
    CONSTRAINT ck_book_published_year CHECK (((published_year >= 1450) AND (published_year <= 2026))),
    CONSTRAINT ck_book_title_not_blank CHECK ((btrim(title) <> ''::text)),
    CONSTRAINT ck_book_total_copies CHECK ((total_copies >= 1))
);


--
-- Name: book_book_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.book ALTER COLUMN book_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.book_book_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: employee; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee (
    employee_id bigint NOT NULL,
    full_name text NOT NULL,
    position_title text NOT NULL,
    email text NOT NULL,
    hired_at date NOT NULL,
    CONSTRAINT ck_employee_email_format CHECK ((email ~ '^[^@\s]+@[^@\s]+\.[^@\s]+$'::text)),
    CONSTRAINT ck_employee_hired_at CHECK (((hired_at >= '2020-01-01'::date) AND (hired_at <= '2026-12-31'::date))),
    CONSTRAINT ck_employee_name_not_blank CHECK ((btrim(full_name) <> ''::text)),
    CONSTRAINT ck_employee_position CHECK ((position_title = ANY (ARRAY['librarian'::text, 'senior librarian'::text, 'archivist'::text])))
);


--
-- Name: employee_employee_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.employee ALTER COLUMN employee_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.employee_employee_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: loan; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.loan (
    loan_id bigint NOT NULL,
    book_id bigint NOT NULL,
    reader_id bigint NOT NULL,
    employee_id bigint NOT NULL,
    issued_at timestamp with time zone DEFAULT now() NOT NULL,
    due_at timestamp with time zone NOT NULL,
    returned_at timestamp with time zone,
    CONSTRAINT ck_loan_due_after_issue CHECK ((due_at > issued_at)),
    CONSTRAINT ck_loan_return_after_issue CHECK (((returned_at IS NULL) OR (returned_at >= issued_at)))
);


--
-- Name: loan_loan_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.loan ALTER COLUMN loan_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.loan_loan_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: reader; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.reader (
    reader_id bigint NOT NULL,
    card_number text NOT NULL,
    full_name text NOT NULL,
    email text NOT NULL,
    registered_at date DEFAULT '2026-12-31'::date NOT NULL,
    is_blocked boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_reader_card_not_blank CHECK ((btrim(card_number) <> ''::text)),
    CONSTRAINT ck_reader_email_format CHECK ((email ~ '^[^@\s]+@[^@\s]+\.[^@\s]+$'::text)),
    CONSTRAINT ck_reader_name_not_blank CHECK ((btrim(full_name) <> ''::text)),
    CONSTRAINT ck_reader_registered_at CHECK (((registered_at >= '2020-01-01'::date) AND (registered_at <= '2026-12-31'::date)))
);


--
-- Name: reader_reader_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.reader ALTER COLUMN reader_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.reader_reader_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Data for Name: book; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.book (book_id, isbn, title, author_name, genre, published_year, total_copies) FROM stdin;
1	978-5-17-043855-6	Prestuplenie i nakazanie	Fedor Dostoevskiy	novel	1866	5
2	978-5-17-146484-4	Idiot	Fedor Dostoevskiy	novel	1869	3
3	978-5-389-15519-0	Bratya Karamazovy	Fedor Dostoevskiy	novel	1880	4
4	978-5-389-06256-6	Voyna i mir	Lev Tolstoy	novel	1869	6
5	978-5-04-107917-8	Anna Karenina	Lev Tolstoy	novel	1877	3
6	978-5-389-01666-8	Master i Margarita	Mikhail Bulgakov	fantasy	1967	5
7	978-5-17-115274-1	Sobachye serdtse	Mikhail Bulgakov	satire	1925	2
8	978-5-04-181594-3	Evgeniy Onegin	Aleksandr Pushkin	poetry	1833	4
9	978-5-17-036272-2	Kapitanskaya dochka	Aleksandr Pushkin	prose	1836	3
10	978-5-389-10005-3	Chapaev i Pustota	Victor Pelevin	satire	1996	2
11	978-5-389-24898-4	Moskva-Petushki	Venedikt Erofeev	poem	1969	4
12	978-5-4467-0659-4	The Metamorphosis	Franz Kafka	novel	1915	1
13	978-5-08-004506-6	Mertvye dushi	Nikolay Gogol	satire	1842	3
14	978-1-5132-0496-3	The Trial	Franz Kafka	fiction	1925	2
15	978-5-17-070384-5	1984	George Orwell	dystopia	1949	4
16	978-5-389-10448-8	We	Yevgeny Zamyatin	dystopia	1924	3
\.


--
-- Data for Name: employee; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.employee (employee_id, full_name, position_title, email, hired_at) FROM stdin;
1	Natalya Ivanova	senior librarian	natalya.ivanova@library.org	2022-03-15
2	Sergey Kuznetsov	librarian	sergey.kuznetsov@library.org	2023-06-01
3	Ekaterina Popova	librarian	ekaterina.popova@library.org	2024-01-10
4	Aleksey Romanov	archivist	aleksey.romanov@library.org	2021-09-20
5	Tatyana Vasilyeva	librarian	tatyana.vasilyeva@library.org	2024-08-12
6	Denis Zaytsev	senior librarian	denis.zaytsev@library.org	2022-11-05
7	Irina Pavlova	librarian	irina.pavlova@library.org	2025-02-01
8	Roman Solovyov	archivist	roman.solovyov@library.org	2023-02-14
9	Viktoriya Borisova	librarian	viktoriya.borisova@library.org	2025-09-01
10	Anton Sokolov	librarian	anton.sokolov@library.org	2026-02-10
\.


--
-- Data for Name: loan; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.loan (loan_id, book_id, reader_id, employee_id, issued_at, due_at, returned_at) FROM stdin;
1	1	1	1	2026-08-10 10:15:00+03	2026-08-24 10:15:00+03	2026-08-20 14:20:00+03
2	4	1	1	2026-09-01 11:00:00+03	2026-09-15 11:00:00+03	2026-09-19 16:10:00+03
3	6	2	2	2026-09-05 12:30:00+03	2026-09-19 12:30:00+03	2026-09-18 09:45:00+03
4	8	2	2	2026-10-20 15:00:00+03	2026-11-03 15:00:00+03	\N
5	2	3	3	2026-09-12 09:40:00+03	2026-09-26 09:40:00+03	2026-09-25 17:05:00+03
6	10	4	1	2026-10-01 13:10:00+03	2026-10-15 13:10:00+03	\N
7	1	4	2	2026-10-10 14:00:00+03	2026-10-24 14:00:00+03	2026-10-22 11:30:00+03
8	7	6	3	2026-10-15 10:00:00+03	2026-10-29 10:00:00+03	2026-10-27 12:00:00+03
9	11	7	5	2026-11-01 16:20:00+03	2026-11-15 16:20:00+03	\N
10	6	8	6	2026-11-02 11:15:00+03	2026-11-16 11:15:00+03	2026-11-14 15:40:00+03
11	12	9	7	2026-11-05 14:45:00+03	2026-11-19 14:45:00+03	\N
12	15	10	1	2026-11-07 10:50:00+03	2026-11-21 10:50:00+03	2026-11-19 13:10:00+03
13	3	1	6	2026-11-10 12:00:00+03	2026-11-24 12:00:00+03	2026-11-23 10:05:00+03
14	5	2	7	2026-11-16 15:10:00+03	2026-11-30 15:10:00+03	\N
15	9	3	2	2026-11-20 09:30:00+03	2026-12-04 09:30:00+03	\N
16	13	8	9	2026-11-21 14:20:00+03	2026-12-05 14:20:00+03	\N
17	14	11	3	2026-11-21 11:40:00+03	2026-12-05 11:40:00+03	\N
18	16	12	5	2026-11-20 16:00:00+03	2026-12-04 16:00:00+03	2026-11-25 12:15:00+03
19	1	13	1	2026-11-22 10:05:00+03	2026-12-06 10:05:00+03	\N
20	4	14	6	2026-11-24 13:50:00+03	2026-12-08 13:50:00+03	\N
\.


--
-- Data for Name: reader; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.reader (reader_id, card_number, full_name, email, registered_at, is_blocked) FROM stdin;
1	LIB-0001	Pavel Androv	pavel.androv@example.com	2025-09-01	f
2	LIB-0002	Daria Victorova	daria.victorova@example.com	2025-09-10	f
3	LIB-0003	Arsen Gimazov	arsen.gimazov@example.com	2025-10-03	f
4	LIB-0004	Gubenko Vera	vera.gubenko@example.com	2025-10-15	f
5	LIB-0005	Gubinskiy Andrey	andrey.gubinskiy@example.com	2025-11-02	t
6	LIB-0006	Karyakin Ivan	ivan.karyakin@example.com	2025-11-20	f
7	LIB-0007	Kilyanova Eva	kilyanova.eva@example.com	2026-01-12	f
8	LIB-0008	Kostenko Dmitriy	dmitriy.kostenko@example.com	2026-01-25	f
9	LIB-0009	Koshkin Konstantin	koshkin.konstantin@example.com	2026-02-04	f
10	LIB-0010	Manoilov Valeriy	manoilov.valeriy@example.com	2026-02-18	f
11	LIB-0011	Petrov Dmitriy	petrov.dmitriy@example.com	2026-03-07	f
12	LIB-0012	Tarasenko Kseniya	tarasenko.kseniya@example.com	2026-03-22	f
13	LIB-0013	Fesenko Daniil	daniil.fesenko@example.com	2026-04-11	f
14	LIB-0014	Chesnokov Anton	chess.anton@example.com	2026-05-05	f
15	LIB-0015	Kirillov Anton	anton.kirillov@example.com	2026-06-19	f
16	LIB-0016	Yakupov Danis	danis.yakupov@example.com	2026-07-08	f
\.


--
-- Name: book_book_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.book_book_id_seq', 16, true);


--
-- Name: employee_employee_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.employee_employee_id_seq', 10, true);


--
-- Name: loan_loan_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.loan_loan_id_seq', 20, true);


--
-- Name: reader_reader_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.reader_reader_id_seq', 16, true);


--
-- Name: book pk_book; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.book
    ADD CONSTRAINT pk_book PRIMARY KEY (book_id);


--
-- Name: employee pk_employee; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee
    ADD CONSTRAINT pk_employee PRIMARY KEY (employee_id);


--
-- Name: loan pk_loan; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.loan
    ADD CONSTRAINT pk_loan PRIMARY KEY (loan_id);


--
-- Name: reader pk_reader; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reader
    ADD CONSTRAINT pk_reader PRIMARY KEY (reader_id);


--
-- Name: book uq_book_isbn; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.book
    ADD CONSTRAINT uq_book_isbn UNIQUE (isbn);


--
-- Name: employee uq_employee_email; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee
    ADD CONSTRAINT uq_employee_email UNIQUE (email);


--
-- Name: reader uq_reader_card_number; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reader
    ADD CONSTRAINT uq_reader_card_number UNIQUE (card_number);


--
-- Name: reader uq_reader_email; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reader
    ADD CONSTRAINT uq_reader_email UNIQUE (email);


--
-- Name: ix_book_genre; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_book_genre ON public.book USING btree (genre);


--
-- Name: ix_loan_active_due_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_loan_active_due_at ON public.loan USING btree (due_at, loan_id) WHERE (returned_at IS NULL);


--
-- Name: ix_loan_book_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_loan_book_id ON public.loan USING btree (book_id);


--
-- Name: ix_loan_employee_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_loan_employee_id ON public.loan USING btree (employee_id);


--
-- Name: ix_loan_reader_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_loan_reader_id ON public.loan USING btree (reader_id);


--
-- Name: loan fk_loan_book; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.loan
    ADD CONSTRAINT fk_loan_book FOREIGN KEY (book_id) REFERENCES public.book(book_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: loan fk_loan_employee; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.loan
    ADD CONSTRAINT fk_loan_employee FOREIGN KEY (employee_id) REFERENCES public.employee(employee_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: loan fk_loan_reader; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.loan
    ADD CONSTRAINT fk_loan_reader FOREIGN KEY (reader_id) REFERENCES public.reader(reader_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- PostgreSQL database dump complete
--

\unrestrict LDsRoL36hJQgpBFlkxwKqhGZbUFKj9RAxBrFHVlnkGL3rgtOhf9aqbnATvahf3R

