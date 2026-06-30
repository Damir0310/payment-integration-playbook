# Grace Period Logic

Grace balances recovery opportunity with commercial policy. Example: five days after a recoverable renewal failure, with retries on days 1 and 3.

```mermaid
flowchart LR
  F[Renewal failed] --> G[Past due + grace]
  G --> R1[Retry 1]
  R1 -->|success| A[Active]
  R1 -->|fail| R2[Retry 2]
  R2 -->|success| A
  R2 -->|fail and deadline| E[Expired]
```

**Acceptance criteria:** Given a soft failure, when policy permits recovery, then set one immutable grace deadline and next retry. Given success during grace, then cancel future retries and restore active status. Given a hard decline, then prompt method update and do not repeatedly charge. Given grace ends without success, then expire once.

Support may grant an extension only with permission, capped duration, reason, and audit. Metrics distinguish recovered revenue from access granted without payment.

