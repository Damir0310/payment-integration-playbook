# Error Codes

| Code | Technical meaning | Business impact | System behavior / message | Monitoring |
|---|---|---|---|---|
| `insufficient_funds` | Issuer decline | Purchase incomplete | No automatic rapid retry; “Try another payment method.” | Rate by method/provider |
| `expired_card` | Payment method expired | Renewal/checkout fails | Request updated method; “Your payment method has expired.” | Renewal cohorts |
| `provider_timeout` | Outcome unknown | Duplicate-charge risk | Query before retry; “Confirmation is taking longer than expected.” | Latency/unknown queue |
| `duplicate_request` | Reused logical command | Usually no impact | Return original result or conflict on changed body | Key conflicts |
| `invalid_amount` | Minor units/range invalid | Request blocked | Reject server-side; generic retry guidance | Product/version bug alert |
| `currency_not_supported` | Currency outside contract | Checkout blocked | Do not submit; show supported option | Configuration alert |
| `webhook_delayed` | Event exceeds delivery SLO | Access/status delayed | Query/resync; neutral status message | Oldest event age |
| `status_mismatch` | Provider/internal disagreement | Financial/access risk | Freeze unsafe action; reconcile/manual review | Immediate alert by value |
| `refund_rejected` | Provider cannot refund | Customer resolution delayed | Release reservation; support review | Rejection reason/rate |

Raw diagnostics remain in restricted logs; external APIs use stable internal codes and correlation IDs.

