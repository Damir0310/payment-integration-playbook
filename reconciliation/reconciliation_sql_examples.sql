-- Assumed keys: internal_payments.provider_payment_id,
-- provider_payments.provider_payment_id, subscriptions.user_id, users.id.

-- Internal payments missing from the provider report.
SELECT i.id, i.provider_payment_id, i.amount, i.currency, i.status
FROM internal_payments AS i
LEFT JOIN provider_payments AS p USING (provider_payment_id)
WHERE i.created_at >= DATE '2026-06-30' AND i.created_at < DATE '2026-07-01'
  AND p.provider_payment_id IS NULL;

-- Provider payments missing internally.
SELECT p.provider_payment_id, p.amount, p.currency, p.status
FROM provider_payments AS p
LEFT JOIN internal_payments AS i USING (provider_payment_id)
WHERE p.report_date = DATE '2026-06-30' AND i.id IS NULL;

-- Amount or currency mismatches.
SELECT i.provider_payment_id, i.amount AS internal_amount, p.amount AS provider_amount,
       i.currency AS internal_currency, p.currency AS provider_currency
FROM internal_payments i JOIN provider_payments p USING (provider_payment_id)
WHERE i.amount IS DISTINCT FROM p.amount OR i.currency IS DISTINCT FROM p.currency;

-- Duplicate successful payments for one merchant order.
SELECT merchant_order_id, COUNT(*) AS success_count, SUM(amount) AS total_amount
FROM internal_payments WHERE status = 'succeeded'
GROUP BY merchant_order_id HAVING COUNT(*) > 1;

-- Successful subscription payment without activated subscription.
SELECT i.id AS payment_id, i.user_id, i.subscription_id
FROM internal_payments i
LEFT JOIN subscriptions s ON s.id = i.subscription_id
WHERE i.status = 'succeeded' AND i.subscription_id IS NOT NULL
  AND (s.id IS NULL OR s.status NOT IN ('active', 'cancelling'));

-- Failed payment with access still active beyond grace.
SELECT i.id AS payment_id, u.id AS user_id, s.id AS subscription_id, s.grace_ends_at
FROM internal_payments i
JOIN subscriptions s ON s.id = i.subscription_id
JOIN users u ON u.id = s.user_id
WHERE i.status = 'failed' AND s.status = 'active'
  AND s.grace_ends_at IS NOT NULL AND s.grace_ends_at < CURRENT_TIMESTAMP;

