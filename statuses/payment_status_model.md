# Payment Status Model

| Status | Meaning / trigger | Next | Customer message |
|---|---|---|---|
| `created` | Product created attempt | pending, cancelled, failed | “Payment started.” |
| `pending` | Provider accepted; outcome unknown | requires_action, processing, succeeded, failed, cancelled | “Waiting for payment confirmation.” |
| `requires_action` | Provider requires customer step | processing, succeeded, failed, cancelled | “Complete the secure payment step.” |
| `processing` | Provider is finalizing | succeeded, failed | “Your payment is being confirmed.” |
| `succeeded` | Authoritative success evidence | partially_refunded, refunded | “Payment complete.” |
| `failed` | Final decline/error | terminal | “Payment could not be completed.” |
| `cancelled` | Provider/product cancelled before success | terminal | “Payment was cancelled.” |
| `partially_refunded` | Some captured value returned | partially_refunded, refunded | “Part of your payment was refunded.” |
| `refunded` | Full captured value returned | terminal | “Your payment was refunded.” |

Provider events or verified status queries trigger financial states; client redirects never do. Business notes and raw provider codes remain separate so mappings can evolve without rewriting history.

