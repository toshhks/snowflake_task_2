-- One procedure replaces the 20 sequential CALL test_2(...) statements.
-- prev_run_date is the previous run_date; the first call uses 2025-01-28.
-- test_2 must already exist and accept (date, timestamp, date).

CREATE OR REPLACE PROCEDURE run_test_2_batch()
LANGUAGE plpgsql
AS $$
DECLARE
  r record;
BEGIN
  FOR r IN
    SELECT
      run_date,
      loaded_at,
      LAG(run_date, 1, DATE '2025-01-28') OVER (ORDER BY run_date) AS prev_run_date
    FROM (
      VALUES
        (DATE '2025-02-06', TIMESTAMP '2025-02-12 09:38:25.999982'),
        (DATE '2025-02-14', TIMESTAMP '2025-02-14 16:17:14.095384'),
        (DATE '2025-02-20', TIMESTAMP '2025-02-21 08:41:53.643244'),
        (DATE '2025-02-25', TIMESTAMP '2025-03-11 15:52:28.575590'),
        (DATE '2025-03-06', TIMESTAMP '2025-03-13 15:35:21.729785'),
        (DATE '2025-03-13', TIMESTAMP '2025-03-13 16:32:27.178218'),
        (DATE '2025-03-20', TIMESTAMP '2025-03-26 08:35:19.585812'),
        (DATE '2025-03-27', TIMESTAMP '2025-03-28 07:23:03.611707'),
        (DATE '2025-04-07', TIMESTAMP '2025-04-08 18:57:03.804270'),
        (DATE '2025-04-10', TIMESTAMP '2025-04-15 11:19:51.275211'),
        (DATE '2025-04-14', TIMESTAMP '2025-04-15 14:34:32.097939'),
        (DATE '2025-04-24', TIMESTAMP '2025-04-24 14:41:48.705573'),
        (DATE '2025-05-02', TIMESTAMP '2025-05-08 11:05:44.640510'),
        (DATE '2025-05-15', TIMESTAMP '2025-05-21 10:00:08.361011'),
        (DATE '2025-05-22', TIMESTAMP '2025-05-28 08:07:06.096731'),
        (DATE '2025-05-29', TIMESTAMP '2025-05-30 10:01:45.906511'),
        (DATE '2025-06-05', TIMESTAMP '2025-06-09 09:22:04.668390'),
        (DATE '2025-06-19', TIMESTAMP '2025-07-03 08:27:40.115104'),
        (DATE '2025-06-26', TIMESTAMP '2025-07-03 09:15:38.292950'),
        (DATE '2025-07-03', TIMESTAMP '2025-07-07 10:53:30.915895')
    ) AS v(run_date, loaded_at)
    ORDER BY run_date
  LOOP
    CALL test_2(r.run_date, r.loaded_at, r.prev_run_date);
  END LOOP;
END;
$$;

CALL run_test_2_batch();
