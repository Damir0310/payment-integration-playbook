# Refund Status Model

```mermaid
stateDiagram-v2
  [*] --> created
  created --> pending: provider accepts
  created --> failed: validation/rejection
  pending --> succeeded: completion event
  pending --> failed: final rejection
  created --> cancelled: withdrawn before processing
```

| Status | Trigger | Next | Customer message |
|---|---|---|---|
| `created` | Authorized internal request | pending, failed, cancelled | “Refund requested.” |
| `pending` | Provider accepted | succeeded, failed | “Your refund is being processed.” |
| `succeeded` | Verified provider completion | terminal | “Refund completed; bank timing may vary.” |
| `failed` | Provider final rejection | manual review/new request | “We could not complete the refund. Support will review it.” |
| `cancelled` | Authorized withdrawal before processing | terminal | “Refund request was cancelled.” |

Reserve the refundable balance while a refund is created/pending to prevent concurrent over-refunding.

