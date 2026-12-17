WITH previous_payments AS (
  SELECT
    transaction_timestamp,
    LAG(transaction_timestamp) OVER (
      PARTITION BY merchant_id, credit_card_id, amount
      ORDER BY transaction_timestamp
    ) AS previous_timestamp
  FROM transactions
)
SELECT
  COUNT(*) AS payment_count
FROM previous_payments
WHERE transaction_timestamp - previous_timestamp <= INTERVAL '10 minutes';
