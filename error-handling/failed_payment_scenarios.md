# Failed Payment Scenarios

| Scenario | Classification | Response |
|---|---|---|
| Checkout decline | Hard or customer-correctable | Keep order unpaid, offer another method, avoid blind retry. |
| Renewal soft decline | Potentially recoverable | Enter past due, schedule bounded retries, notify, retain grace access. |
| Timeout after create | Unknown | Look up by idempotency key/provider ID before any new create. |
| Success webhook delayed | Pending evidence | Show processing, query after threshold, reconcile later. |
| Duplicate success events | Delivery duplicate | Deduplicate event and fulfillment effect. |
| Amount/status mismatch | Integrity issue | Do not fulfill or revoke automatically without policy; open investigation. |

Failure handling should preserve the customer's ability to recover without creating repeated charges. Store attempt number, category, next retry, provider code, and final resolution.

