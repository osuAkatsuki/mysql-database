-- Counts the months that were bought since payments-service began to keep PayPal's notifications, in November 2023.
-- It only kept those that it gave Akatsuki+ for. Those of the old supporter tier count too.
-- "custom" says who got it, as "userid=1001", and "option_selection1" for how long, such as "3 months".
-- It sets the number instead of adding to it, so it can run again if it fails.

UPDATE users
INNER JOIN (
    SELECT user_id, SUM(months) AS months
    FROM (
        SELECT
            transaction_id,
            MAX(CAST(REGEXP_SUBSTR(notification->>'$.custom', '(?<=userid=)[0-9]+') AS UNSIGNED)) AS user_id,
            MAX(CAST(REGEXP_SUBSTR(notification->>'$.option_selection1', '^[0-9]+') AS UNSIGNED)) AS months
        FROM notifications
        WHERE notification->>'$.payment_status' = 'Completed'
        GROUP BY transaction_id
    ) payments
    GROUP BY user_id
) bought ON bought.user_id = users.id
SET users.akatsuki_plus_months = bought.months;
