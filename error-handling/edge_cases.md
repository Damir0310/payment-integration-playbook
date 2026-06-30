# Payment Edge Cases

- Provider succeeds while the client sees a timeout: show processing; resync; do not create a second attempt automatically.
- Two browser tabs submit the same order: unique order effect plus idempotency returns one logical payment.
- Cancellation races with success: accept the provider's authoritative outcome and refund under policy if needed.
- Currency has zero or three decimal minor units: use a currency metadata table, never floating point.
- Webhook success precedes API response: upsert/link using stable IDs and make response handling transition-safe.
- Partial refunds run concurrently: lock or atomically reserve refundable balance.
- Subscription is cancelled during renewal: define a cutoff; serialize period renewal and cancellation decisions.
- User account is deleted while financial retention remains: pseudonymize the customer reference while preserving audit evidence.
- Provider sends an unknown state: store raw state, map to `review_required`, alert, and avoid fulfillment.

