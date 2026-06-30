# Payment Lifecycle

```mermaid
stateDiagram-v2
  [*] --> created
  created --> pending: provider accepts
  pending --> requires_action: customer step required
  requires_action --> processing: action completed
  pending --> processing: asynchronous method
  processing --> succeeded: confirmation received
  created --> cancelled: merchant cancels
  pending --> cancelled: customer or timeout policy
  pending --> failed: decline or validation failure
  processing --> failed: final rejection
  succeeded --> partially_refunded
  succeeded --> refunded
  partially_refunded --> refunded
```

| Stage | Product behavior | Important evidence |
|---|---|---|
| Created | Reserve order; do not grant access | Internal order and idempotency key |
| Pending/action | Show next step and expiry | Provider ID, checkout session |
| Processing | Show neutral status; poll only within limits | Last provider response/event |
| Succeeded | Activate once, issue receipt | Provider confirmation and amount |
| Failed/cancelled | Release reservation; offer safe retry | Stable reason category |
| Refunded | Adjust financial state; preserve original payment | Refund ID and cumulative amount |

Terminal does not always mean immutable: a successful payment may later be refunded or disputed. Store timestamps per transition and reject transitions not permitted by the status matrix.

