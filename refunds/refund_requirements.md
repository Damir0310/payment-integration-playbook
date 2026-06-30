# Refund Requirements

- Only succeeded, refundable payments are eligible.
- Full refund equals remaining captured balance; partial refund is a positive minor-unit amount below it.
- Include pending refunds when calculating available balance.
- Currency always matches the original payment.
- Actor, reason code, customer note, correlation ID, and approval evidence are audited.
- Provider success changes payment to partially/full refunded based on cumulative successful amount.
- Provider rejection releases the reserved balance and creates a support-visible task.

```mermaid
stateDiagram-v2
  [*] --> requested
  requested --> pending: PayBridge accepts
  requested --> failed: rejected
  pending --> succeeded: completion event
  pending --> failed: final failure
```

Refund timing and subscription cancellation are separate decisions; neither should silently imply the other.

