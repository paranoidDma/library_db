DB_USER ?= postgres
DUMP_FILE ?= d.petrov.sql

.PHONY: db check

db:
	psql -U $(DB_USER) -v ON_ERROR_STOP=1 -f $(DUMP_FILE) postgres

check:
	psql -U $(DB_USER) -d "d.petrov" -c "\dt"
