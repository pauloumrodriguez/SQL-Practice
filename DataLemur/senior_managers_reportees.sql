WITH manager_reports AS (
  SELECT DISTINCT
    managers.emp_id,
    managers.manager_id AS senior_id,
    managers.manager_name AS senior_name
  FROM employees AS emp
  JOIN employees AS managers
    ON emp.manager_id = managers.emp_id
  WHERE managers.manager_id IS NOT NULL
)
SELECT
  senior_name AS manager_name,
  COUNT(DISTINCT emp_id) AS direct_reportees
FROM manager_reports
WHERE senior_id NOT IN (
  SELECT senior_id
  FROM manager_reports
  WHERE emp_id IN (
    SELECT senior_id
    FROM manager_reports
  )
)
GROUP BY senior_id, senior_name
ORDER BY direct_reportees DESC;
