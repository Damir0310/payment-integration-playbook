# Webhook Test Cases

| ID / priority | Preconditions | Steps | Expected result |
|---|---|---|---|
| WH-001 / P0 Valid success | Pending payment, valid fictional signature | Send `payment.succeeded` | Persisted, 2xx, succeeded once, fulfillment once. |
| WH-002 / P0 Duplicate | WH-001 processed | Send same event twice | Second is acknowledged no-op; duplicate metric increments. |
| WH-003 / P0 Delayed | Payment locally pending | Delay event beyond threshold, then deliver | UI remains neutral; event applies if newer; latency measured. |
| WH-004 / P0 Invalid signature | None | Send altered body/signature | Rejected; no inbox/business mutation; alert recorded. |
| WH-005 / P1 Out of order | Success version 4 applied | Send pending version 3 | Evidence retained; state does not regress. |
| WH-006 / P1 Worker failure | Valid inbox event | Fail worker until limit | Receiver already acknowledged; retries then manual-review queue. |

