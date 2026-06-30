# Payment Test Cases

| ID / priority | Title and preconditions | Steps | Expected result |
|---|---|---|---|
| PAY-001 / P0 | Successful payment; valid order and sandbox method | Create, complete checkout, deliver success webhook | One charge and one fulfillment; IDs, amount, currency, audit match. |
| PAY-002 / P0 | Failed payment; provider configured to decline | Create and complete checkout | Attempt becomes failed; order unpaid; safe message; no access. |
| PAY-003 / P0 | Duplicate request; existing idempotency key | Send identical create twice concurrently | Same logical result/provider ID; one charge. |
| PAY-004 / P1 | Idempotency conflict | Reuse key with different amount | `409`; original result unchanged; alert/metric recorded. |
| PAY-005 / P0 | Lost create response | Make provider accept, force client timeout, retry same key | Original payment recovered; no second charge. |

Capture correlation IDs and verify database, provider sandbox, customer UI, and emitted events—not only the HTTP response.

