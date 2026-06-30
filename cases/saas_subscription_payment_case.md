# Case: SaaS Subscription Payments

**Context/problem:** A collaboration SaaS needs a seven-day trial, monthly renewal, reliable recovery, expiration, and admin visibility without duplicate billing.  
**Stakeholders:** Subscribers, product, billing engineering, QA, support, finance.  
**Scope:** Trial consent, first charge, recurring invoices, webhooks, two recovery retries, five-day grace, cancellation, monitoring. **Out of scope:** Tax calculation, multi-provider routing, disputes.

**Key requirements:** Unique invoice per billing period; verified success activates one period; hard declines request method update; end-of-period cancellation stops future invoices; admins see an immutable timeline.

**User stories:** As a subscriber, I see the charge date and can cancel. As support, I can explain every attempt without changing financial truth.

```mermaid
flowchart LR
  T[Trial] --> B[First bill]
  B -->|success| A[Active]
  A --> R[Renewal]
  R -->|success| A
  R -->|fail| G[Grace + retry]
  G -->|recovered| A
  G -->|deadline| E[Expired]
```

**Metrics:** trial conversion, first/eventual renewal success, recovery, involuntary churn, success-to-access latency. **Risks:** duplicate scheduler, lost success event, cancellation race, stale access. **Outcome:** predictable recurring revenue and explainable entitlement decisions.

