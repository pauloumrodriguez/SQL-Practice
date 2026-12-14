WITH call_gaps AS (
  SELECT
    policy_holder_id,
    call_date,
    LAG(call_date) OVER (
      PARTITION BY policy_holder_id
      ORDER BY call_date
    ) AS previous_call
  FROM callers
)
SELECT
  COUNT(DISTINCT policy_holder_id) AS policy_holder_count
FROM call_gaps
WHERE previous_call IS NOT NULL
  AND call_date - previous_call <= INTERVAL '7 days';
