# Provider vs Internal Payments

| Field | Internal source | Provider source | Comparison rule |
|---|---|---|---|
| Payment ID | `provider_payment_id` | `provider_payment_id` | Exact, unique when non-null |
| Order reference | Product order | Merchant reference | Exact after documented normalization |
| Amount | Expected/captured minor units | Provider amount | Exact integer equality |
| Currency | ISO code | ISO code | Exact uppercase equality |
| Status | Product mapping | Raw status | Compare through versioned mapping |
| Time | Product timestamps | Provider timestamps | Compare in UTC; business-date cutoff explicit |

Do not silently “fix” records by overwriting them. Corrections should run through the same state service, create audit evidence, and preserve the original discrepancy. Report late-arriving transactions separately from true missing records.

