# Functional Requirements

| ID | Behavior | Acceptance summary |
|---|---|---|
| FR-01 | Create payment | Validate offer server-side, persist attempt, send idempotency key, return next action. |
| FR-02 | Query payment | Authorized callers can retrieve normalized and raw provider state. |
| FR-03 | Confirm payment | Apply a valid success once; activate the matching order/subscription once. |
| FR-04 | Handle failure | Store category/code, expose a safe message, and schedule retry only when allowed. |
| FR-05 | Cancel payment | Cancel only cancellable states and record provider outcome. |
| FR-06 | Create refund | Validate payment, policy, amount, currency, permissions, and cumulative balance. |
| FR-07 | Process webhooks | Verify signature/timestamp, deduplicate event ID, persist payload, process asynchronously. |
| FR-08 | Handle ordering | Compare event time/version and block state regression while retaining evidence. |
| FR-09 | Manage subscription | Maintain period dates, next billing date, cancellation mode, grace end, and access status. |
| FR-10 | Admin monitoring | Search by internal/provider ID, view timelines, flag mismatch, and trigger controlled resync. |
| FR-11 | Reconcile | Import provider records and classify missing, amount, currency, status, and entitlement mismatches. |
| FR-12 | Audit | Record user/system actor, correlation ID, before/after state, and reason for material changes. |

## Cross-flow rules

All create commands return or persist a correlation ID. Customer-facing responses never expose raw provider diagnostics. Webhook HTTP acknowledgement is separate from business processing success. A failed processing job is retried from the durable event record and ultimately moved to manual review.

