WITH monthly_logins AS (
  SELECT DISTINCT
    user_id,
    EXTRACT(MONTH FROM login_date)::INT AS mth
  FROM user_logins
)
SELECT
  curr_month.mth,
  COUNT(*) AS reactivated_users
FROM monthly_logins AS curr_month
LEFT JOIN monthly_logins AS prev_month
  ON curr_month.user_id = prev_month.user_id
  AND prev_month.mth = curr_month.mth - 1
WHERE prev_month.user_id IS NULL
GROUP BY curr_month.mth
ORDER BY curr_month.mth;
