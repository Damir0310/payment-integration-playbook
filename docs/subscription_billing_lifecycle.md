# Subscription Billing Lifecycle

Subscription billing coordinates a commercial agreement, recurring attempts, invoice periods, and product access. The payment method is not the subscription, and a failed attempt is not automatically an expired subscription.

```mermaid
stateDiagram-v2
  [*] --> trialing
  trialing --> active: first payment succeeds
  trialing --> expired: trial ends without payment
  active --> past_due: renewal fails
  past_due --> active: recovery succeeds
  past_due --> expired: grace period ends
  active --> cancelling: cancel at period end
  cancelling --> expired: paid period ends
  active --> cancelled: immediate cancellation
```

## Renewal sequence

1. Select subscriptions whose `next_billing_at` is due and lock each billing period.
2. Create one invoice and one logical payment attempt for that period.
3. Submit a provider payment using a deterministic idempotency key.
4. On success, advance `current_period_end` exactly once and schedule the next renewal.
5. On recoverable failure, enter `past_due`, notify the user, and schedule bounded retries.
6. At grace-period end, expire access unless a verified payment or approved exception exists.

Plan changes, cancellations, and retries must state which price version and billing period they affect. Never infer entitlement solely from the latest payment row.

