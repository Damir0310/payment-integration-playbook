# Webhook Overview

Webhooks notify the product of changes that finish after an API response: customer action, asynchronous authorization, refund completion, or renewal. They reduce polling but are not assumed to be unique, ordered, or instantly delivered.

```mermaid
flowchart LR
  P[PayBridge] -->|signed event| R[Receiver]
  R --> V{Verify signature and time}
  V -->|invalid| X[Reject and alert]
  V -->|valid| I[(Event inbox)]
  I --> A[Acknowledge 2xx]
  I --> Q[Queue worker]
  Q --> D{Already processed?}
  D -->|yes| N[No-op]
  D -->|no| T[Validate transition and apply atomically]
  T --> O[Metrics and audit]
```

The receiver should perform bounded verification and durable storage before acknowledging. Slow business actions belong in workers. Status queries and reconciliation remain necessary when an event is missing or inconsistent.

