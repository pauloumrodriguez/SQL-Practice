WITH turbotax_years AS (
  SELECT DISTINCT
    user_id,
    EXTRACT(YEAR FROM filing_date)::INT AS filing_year
  FROM filed_taxes
  WHERE product LIKE 'TurboTax%'
),
grouped_years AS (
  SELECT
    user_id,
    filing_year - ROW_NUMBER() OVER (
      PARTITION BY user_id
      ORDER BY filing_year
    ) AS year_group
  FROM turbotax_years
)
SELECT DISTINCT
  user_id
FROM grouped_years
GROUP BY user_id, year_group
HAVING COUNT(*) >= 3
ORDER BY user_id;
