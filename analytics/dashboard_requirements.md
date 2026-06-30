# Dashboard Requirements

| Page | Required content | Alert/drill-down |
|---|---|---|
| Payments overview | Volume/value, success/failure, method/currency/provider | Attempt timeline by correlation/order ID |
| Failed payments | Reason categories, unknown outcomes, retry recovery, churn | Spike vs baseline and oldest unknown |
| Refunds | Requested/succeeded/failed value, reasons, p95 time | Rejections and aged pending |
| Subscriptions | Trials, conversion, due renewals, recovery, churn, MRR | Period/subscription timeline |
| Reconciliation | Mismatch count/value by class and age | Material or overdue mismatch |
| Provider health | API latency/errors, webhook delay, signature failures | SLO burn and circuit state |

Global filters: UTC/business date, provider, environment, currency, method, product, new/renewal, and test exclusion. Show freshness, metric definitions, owner, and links to privacy-safe admin records. Role-based exports must not expose unnecessary customer data.

