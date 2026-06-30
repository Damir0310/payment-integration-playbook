# Non-Functional Requirements

| Area | Requirement / target |
|---|---|
| Availability | Checkout orchestration target 99.9% monthly, excluding documented provider outage. |
| Latency | p95 create-payment API under 2 seconds when the provider responds within its budget. |
| Webhooks | Persist and acknowledge valid events within 2 seconds; p95 business processing under 60 seconds. |
| Reliability | At-least-once event handling with idempotent effects and a dead-letter/manual-review path. |
| Recovery | RPO <= 5 minutes for operational event records; RTO <= 60 minutes for payment processing service. |
| Security | TLS in transit; secrets in managed storage; least privilege; signature verification; redacted logs. |
| Privacy | Collect only necessary data; apply documented retention and deletion rules to non-financial data. |
| Auditability | Material state changes are append-only or reconstructable and retained per business policy. |
| Scalability | Sustain 3x forecast peak and absorb webhook bursts through a queue. |
| Observability | Metrics, traces, structured logs, dashboards, and actionable alerts by provider and flow. |
| Accessibility | Checkout status and errors are keyboard accessible and not conveyed by color alone. |
| Compatibility | Contracts are versioned; additive provider fields do not break parsing. |

Targets are examples and should be negotiated using traffic, risk, and provider service levels. Load and disaster-recovery tests must prove the agreed thresholds before launch.

