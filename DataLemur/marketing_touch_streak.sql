WITH contact_weeks AS (
  SELECT DISTINCT
    contact_id,
    DATE_TRUNC('week', event_date)::DATE AS touch_week
  FROM marketing_touches
),
grouped_weeks AS (
  SELECT
    contact_id,
    touch_week - 7 * ROW_NUMBER() OVER (
      PARTITION BY contact_id
      ORDER BY touch_week
    )::INT AS week_group
  FROM contact_weeks
),
streak_contacts AS (
  SELECT contact_id
  FROM grouped_weeks
  GROUP BY contact_id, week_group
  HAVING COUNT(*) >= 3
)
SELECT
  email
FROM crm_contacts
WHERE contact_id IN (
    SELECT contact_id
    FROM streak_contacts
  )
  AND contact_id IN (
    SELECT contact_id
    FROM marketing_touches
    WHERE event_type = 'trial_request'
  );
