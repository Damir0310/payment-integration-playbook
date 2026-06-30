# Failed Payment Metrics

| Metric | Formula | Interpretation | View |
|---|---|---|---|
| Failure rate | Final failed attempts / completed attempts | Overall friction; segment by provider, method, currency, and new/renewal. | Trend + breakdown |
| Recovery rate | Failed logical payments later succeeded / recoverable failures | Measures retry and update-method effectiveness. | Recovery funnel |
| Unknown outcome age | Now - first unknown timestamp | Operational risk of timeouts/delays. | Age buckets |
| Churn after failed payment | Subscribers lost after failed renewal / subscribers with failed renewal | Connects billing failure to retention. | Cohort comparison |

Example: a 30% recovery rate with rising complaints may indicate retries recover money but communication is poor. Count logical payments, not every retry, in customer-level denominators.

