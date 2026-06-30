# Webhook Event Catalog

| Event | Trigger | Product action |
|---|---|---|
| `payment.created` | Provider accepted object | Link provider ID; no fulfillment. |
| `payment.succeeded` | Payment confirmed | Mark succeeded and fulfill exactly once. |
| `payment.failed` | Final attempt failure | Store category, release reservation, notify safely. |
| `payment.cancelled` | Payment cancelled | Close attempt if transition is valid. |
| `refund.created` | Refund accepted | Mark pending; retain refund balance reservation. |
| `refund.succeeded` | Funds return accepted/completed | Mark succeeded and update cumulative refund. |
| `refund.failed` | Refund rejected | Release reserved refundable balance; queue review. |
| `subscription.renewed` | Renewal payment confirmed | Advance one period exactly once. |
| `subscription.expired` | Provider-side agreement ended | Validate local access policy and expire/resync. |

Unknown event types are stored and acknowledged but ignored with a metric. Breaking schema versions go to quarantine; they must not be retried forever against incompatible code.

