WITH inventory_summary AS (
  SELECT
    item_type,
    SUM(square_footage) AS total_sqft,
    COUNT(*) AS item_count
  FROM inventory
  GROUP BY item_type
),
prime_occupied AS (
  SELECT
    FLOOR(500000 / total_sqft) * total_sqft AS prime_sqft
  FROM inventory_summary
  WHERE item_type = 'prime_eligible'
)
SELECT
  item_type,
  CASE
    WHEN item_type = 'prime_eligible'
      THEN FLOOR(500000 / total_sqft) * item_count
    ELSE FLOOR((500000 - prime_occupied.prime_sqft) / total_sqft) * item_count
  END AS item_count
FROM inventory_summary
CROSS JOIN prime_occupied
ORDER BY item_type DESC;
