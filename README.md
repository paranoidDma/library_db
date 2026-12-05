# library_db — проект базы данных на PostgreSQL
В репозитории находятся дамп базы данных `d.petrov.sql`, `Makefile` для воспроизводимого развёртывания и проверки

В папке queries лежат отдельные sql-запросы

Также прикреплен отчет с описанием схемы бд, запросами и результами
# Требования
**PostgreSQL 18**

**GNU Make**
# Запуск и проверка
```bash
make db
make check
```
Если make не установлен, дамп можно развернуть напрямую через psql:
```
psql -U postgres -v ON_ERROR_STOP=1 -f d.petrov.sql postgres
```
