WITH server_sessions AS (
  SELECT
    session_status,
    status_time AS start_time,
    LEAD(status_time) OVER (
      PARTITION BY server_id
      ORDER BY status_time
    ) AS stop_time
  FROM server_utilization
)
SELECT
  FLOOR(
    EXTRACT(EPOCH FROM SUM(stop_time - start_time)) / 86400
  )::INT AS total_uptime_days
FROM server_sessions
WHERE session_status = 'start'
  AND stop_time IS NOT NULL;
