WITH searches_expanded AS (
  SELECT searches
  FROM search_frequency
  CROSS JOIN GENERATE_SERIES(1, num_users)
)
SELECT
  ROUND(
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY searches)::DECIMAL,
    1
  ) AS median
FROM searches_expanded;
