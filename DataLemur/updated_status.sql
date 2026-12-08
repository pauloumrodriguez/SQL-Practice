SELECT
  COALESCE(advertiser.user_id, daily_pay.user_id) AS user_id,
  CASE
    WHEN daily_pay.paid IS NULL THEN 'CHURN'
    WHEN advertiser.status IS NULL THEN 'NEW'
    WHEN advertiser.status = 'CHURN' THEN 'RESURRECT'
    ELSE 'EXISTING'
  END AS new_status
FROM advertiser
FULL OUTER JOIN daily_pay
  ON advertiser.user_id = daily_pay.user_id
ORDER BY user_id;
