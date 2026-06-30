# Subscription Status Model

| Status | Trigger / meaning | Next | Customer message |
|---|---|---|---|
| `trialing` | Trial started; access available | active, expired, cancelled | “Your trial ends on {date}.” |
| `active` | Paid period confirmed | past_due, cancelling, cancelled | “Your plan renews on {date}.” |
| `past_due` | Renewal failed; policy may retain access | active, expired, cancelled | “Update payment by {date} to keep access.” |
| `cancelling` | End-of-period cancellation requested | active, expired | “Access continues until {date}.” |
| `cancelled` | Immediate cancellation | terminal | “Subscription cancelled.” |
| `expired` | Trial/paid/grace period ended | active only via explicit reactivation | “Your subscription has ended.” |

Subscription status is triggered by billing policy plus confirmed payment evidence. Store `current_period_start`, `current_period_end`, `grace_ends_at`, and cancellation mode; do not derive access from a label alone.

