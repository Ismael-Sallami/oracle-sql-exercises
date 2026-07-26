#!/usr/bin/env python3
"""Run the schema, the seed data and every query against a real Oracle.

Parsing SQL only proves it is well formed. This actually creates the tables,
loads the rows and executes the twenty queries, so a wrong column name or a
broken constraint fails instead of passing quietly.

Uses python-oracledb in thin mode, so no Oracle client is needed.

    pip install oracledb
    python3 tools/run-against-oracle.py

Connection comes from ORACLE_DSN, ORACLE_USER and ORACLE_PASSWORD, defaulting
to the gvenzl/oracle-free container used in CI.

@author Ismael Sallami Moreno
"""

import os
import pathlib
import re
import sys

import oracledb

DSN = os.environ.get("ORACLE_DSN", "localhost:1521/FREEPDB1")
USER = os.environ.get("ORACLE_USER", "system")
PASSWORD = os.environ.get("ORACLE_PASSWORD", "test")

SCHEMA = pathlib.Path("src/01-schema.sql")
SEED = pathlib.Path("src/02-seed.sql")
QUERIES = pathlib.Path("src/03-queries.sql")

# A line comment can hide a semicolon, so strip comments before splitting.
LINE_COMMENT = re.compile(r"--[^\n]*")

# Oracle error codes that are fine on a clean database: "table does not exist"
# and "no such constraint", both raised by the DROP TABLE header of the schema.
MISSING_OBJECT = (942, 2289)


def statements(path: pathlib.Path) -> list[str]:
    """Split a script into statements. Safe here: there are no PL/SQL blocks."""
    sql = LINE_COMMENT.sub("", path.read_text(encoding="utf-8"))
    return [s.strip() for s in sql.split(";") if s.strip()]


def run_script(cursor, path: pathlib.Path, *, tolerate_missing: bool = False) -> int:
    done = 0
    for statement in statements(path):
        try:
            cursor.execute(statement)
            done += 1
        except oracledb.DatabaseError as error:
            (info,) = error.args
            if tolerate_missing and info.code in MISSING_OBJECT:
                continue
            print(f"\nFAIL in {path}:\n{statement[:400]}\n  ORA-{info.code:05d}: {info.message}")
            raise
    return done


def main() -> int:
    print(f"connecting to {DSN} as {USER}")
    with oracledb.connect(user=USER, password=PASSWORD, dsn=DSN) as connection:
        cursor = connection.cursor()

        count = run_script(cursor, SCHEMA, tolerate_missing=True)
        print(f"{SCHEMA}: {count} statements")

        count = run_script(cursor, SEED)
        connection.commit()
        print(f"{SEED}: {count} statements")

        for table in ("Equipos", "Jugadores", "Encuentros", "Faltas"):
            cursor.execute(f"SELECT COUNT(*) FROM {table}")
            print(f"  {table:12s} {cursor.fetchone()[0]:3d} rows")

        # Every query must execute and come back with a result set.
        queries = statements(QUERIES)
        for number, query in enumerate(queries, start=1):
            cursor.execute(query)
            print(f"  query {number:2d}: {len(cursor.fetchall()):3d} rows")
        print(f"{QUERIES}: {len(queries)} queries, all executed")

    print("\nOK")
    return 0


if __name__ == "__main__":
    sys.exit(main())
