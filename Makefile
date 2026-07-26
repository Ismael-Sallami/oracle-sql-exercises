# oracle-sql-exercises — checks and a real run.
#
# `make parse` needs nothing but sqlfluff. `make run` needs an Oracle to talk
# to; `make db-up` starts one in Docker.
#
# @author Ismael Sallami Moreno

# .sqlfluffignore lists the two scratch files that hold SQL*Plus commands.
SQL_FILES = $(shell grep -hv '^#' .sqlfluffignore | sed '/^$$/d' > /tmp/.sqlign; \
            find src -name '*.sql' | grep -vxFf /tmp/.sqlign)
DB_CONTAINER = oracle-sql-exercises

.PHONY: all check parse lint run db-up db-down clean

all: check

check: parse

# Every script must parse as Oracle SQL.
parse:
	@for f in $(SQL_FILES); do \
		sqlfluff parse --dialect oracle "$$f" > /dev/null || exit 1; \
		echo "  ok  $$f"; \
	done
	@echo "$(words $(SQL_FILES)) file(s) parsed"

# Style rules. Reported, not enforced: see .sqlfluff.
lint:
	-sqlfluff lint --dialect oracle src

# Create the schema, load the data and execute all twenty queries.
run:
	python3 tools/run-against-oracle.py

# A throwaway Oracle for `make run`. Takes a couple of minutes to be ready.
db-up:
	docker run -d --name $(DB_CONTAINER) -e ORACLE_PASSWORD=test \
		-p 1521:1521 gvenzl/oracle-free:slim
	@echo "wait for 'DATABASE IS READY TO USE' in: docker logs -f $(DB_CONTAINER)"

db-down:
	-docker rm -f $(DB_CONTAINER)

clean: db-down
