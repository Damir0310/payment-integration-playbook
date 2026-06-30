# Assumptions and Constraints

| Type | Statement | Validation / consequence |
|---|---|---|
| Assumption | PayBridge supports idempotency keys on create commands. | Verify contract; otherwise add an internal uniqueness boundary. |
| Assumption | Provider events contain stable event and object IDs. | Confirm sandbox payloads before event schema freezes. |
| Assumption | Product prices use minor units and ISO currency codes. | Centralize currency exponent validation. |
| Assumption | Hosted checkout limits handling of sensitive payment details. | Architecture review must confirm redirect and callback domains. |
| Constraint | Client redirects are not proof of payment. | Use webhook/query evidence before fulfillment. |
| Constraint | Webhooks may be duplicated, delayed, and reordered. | Durable inbox, deduplication, version checks, replay. |
| Constraint | Provider availability is external. | Timeouts, circuit breaker, degraded UX, resync procedure. |
| Constraint | Refunds may take time and may be rejected. | Model asynchronous refund states and do not promise an exact bank date. |
| Constraint | Historical financial records must remain explainable. | No destructive edits; append adjustments and preserve raw evidence. |
| Constraint | One launch release supports USD and EUR only. | Reject other currencies server-side and surface a clear message. |

## Decision log practice

Each changed assumption should become a dated decision with owner, affected requirements, migration need, and test impact. A disproved assumption is a design input, not a quiet implementation detail.
