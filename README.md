# snowflake_task_2

Replaces 20 separate `CALL test_2(...)` statements with one stored procedure that runs the same batch in a loop.

The run dates are not a regular calendar series (the gaps are 3–14 days), and each timestamp is an independent historical value. The procedure stores only `(run_date, loaded_at)` and derives the third argument:

- the first call uses `2025-01-28`
- every later call uses the previous `run_date`

Calls run in `run_date` order, which matches the original script. The first error stops the loop.

## Files

- `postgres_test_2_loop.sql` creates `run_test_2_batch()` in PostgreSQL (PL/pgSQL `FOR` loop) and calls it.
- `snowflake_test_2_loop.sql` creates `run_test_2_batch()` in Snowflake (SQL Scripting cursor `FOR` loop) and calls it.

Both files call the existing `test_2`. They do not create it.

`test_2` must accept:

- PostgreSQL: `(date, timestamp, date)`
- Snowflake: `(DATE, TIMESTAMP_NTZ, DATE)`

## Run

PostgreSQL, in the database where `test_2` already exists:

```bash
psql -h HOST -p 5432 -U USER -d DATABASE -f postgres_test_2_loop.sql
```

Snowflake: open a SQL worksheet in the database and schema where `test_2` exists, paste `snowflake_test_2_loop.sql`, and run it. The script creates the procedure, then `CALL run_test_2_batch()` issues all 20 calls.
