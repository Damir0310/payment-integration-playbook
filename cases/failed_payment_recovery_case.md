# Case: Failed Payment Recovery

**Context/problem:** A subscription product loses customers after recoverable renewal failures.  
**Stakeholders:** Customers, retention/product, billing, support, analytics, finance.  
**Scope:** Failure classification, retry on days 1 and 3, five-day grace, notifications, method update, recovery analytics. **Out of scope:** Pricing changes and acquisition campaigns.

**Key requirements:** Hard declines are not blindly retried; one charge per logical attempt; retries stop on success/cancel/grace end; messages state deadline; access expires once.

**User stories:** As a customer, I can fix my method before access ends. As product, I can measure recovered revenue without inflating attempts.

```mermaid
flowchart LR
  F[Renewal failure] --> C{Recoverable?}
  C -->|no| U[Update method]
  C -->|yes| G[Grace]
  G --> R[Bounded retries]
  R -->|success| A[Active]
  R -->|deadline| E[Expired]
```

**Metrics:** recoverable failures, eventual recovery, message engagement, post-failure churn, complaints. **Risks:** retry storm, duplicate charge, poor classification, notification fatigue. **Outcome:** lower involuntary churn with bounded, measurable customer-friendly recovery.

