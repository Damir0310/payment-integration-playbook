# Business Requirements

| ID | Requirement | Measure |
|---|---|---|
| BR-01 | Customers can complete one-time purchases in supported currencies. | Confirmed orders equal successful unique payments. |
| BR-02 | Eligible products support trial and recurring subscription billing. | Renewal and trial conversion are measurable by cohort. |
| BR-03 | Access is activated only after authoritative confirmation. | No activation from client redirect alone. |
| BR-04 | Recoverable failures receive bounded retries and clear communication. | Retry recovery and post-failure churn are reported. |
| BR-05 | Authorized staff can issue full or partial refunds within policy. | Every refund is permissioned, traceable, and reconciled. |
| BR-06 | Provider events are processed reliably. | Duplicate events cause no duplicate financial or access effect. |
| BR-07 | Operations can search and diagnose payment timelines. | Admin view links order, payment, events, refunds, subscription. |
| BR-08 | Finance can reconcile internal and provider records daily. | Material mismatches enter an owned investigation queue. |

## Scope examples

- A one-time USD 49.00 purchase using a hosted PayBridge checkout.
- A monthly USD 19.00 subscription after a seven-day trial.
- Confirmation by signed webhook with status-query fallback.
- Failure handling for declines, timeouts, and delayed notifications.
- Full and partial refunds that never exceed the captured amount.

## Business rules

- Amount and currency become immutable after provider submission.
- One order may have multiple attempts but at most one accepted successful effect unless split payment is explicitly supported.
- Cumulative successful refunds cannot exceed the successful captured amount.
- Manual overrides require role-based permission, reason, actor, and audit timestamp.

