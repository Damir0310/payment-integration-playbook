# Retry Strategy

Retry only operations that are safe and plausibly transient.

| Operation | Strategy |
|---|---|
| Create after connection timeout | Query by idempotency key; repeat same key/body only if contract permits. |
| Status query | Exponential backoff with jitter; honor `Retry-After`; cap polling duration. |
| Webhook processing | Retry from durable inbox; 1m, 5m, 30m, 2h; then manual review. |
| Renewal soft decline | Business schedule such as day 1, 3, and 5; stop on success, hard decline, cancellation, or grace end. |
| Refund creation timeout | Query/reconcile before repeating same idempotency key. |

Use a retry budget, circuit breaker for provider outages, and concurrency lock per payment/subscription period. Never automatically retry invalid amount, unsupported currency, expired credentials, or a known hard decline. Report recovery rate and charges per logical operation.

