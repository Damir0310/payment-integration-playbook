# Recurring Payment Flow

**Context:** Renew active subscriptions without duplicate billing.

Scheduler selects due periods using a lock; billing creates a unique invoice `(subscription_id, period_start)`; the provider command uses a deterministic idempotency key. Success advances dates once and emits `subscription.renewed`; failure starts recovery without creating a new invoice.

**User story:** As a subscriber, I want uninterrupted access when renewal succeeds.

**Acceptance criteria:** Given an active due subscription, when renewal succeeds, then period end advances exactly one interval. Given the scheduler runs twice, when both workers compete, then one logical charge is submitted. Given an unknown provider outcome, when the worker retries, then it queries/reuses the same key before charging.

Edge cases: plan change at boundary, daylight-saving dates, provider outage, cancellation race. Support can see invoice, attempt count, next retry, and provider evidence but cannot force success.

