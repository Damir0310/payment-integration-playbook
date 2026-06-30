# Status Transition Matrix

| Object | From | Allowed to | Guard |
|---|---|---|---|
| Payment | created | pending, failed, cancelled | Provider object linked or final error |
| Payment | pending | requires_action, processing, succeeded, failed, cancelled | Newer authoritative evidence |
| Payment | requires_action | processing, succeeded, failed, cancelled | Customer/provider outcome |
| Payment | processing | succeeded, failed | Final provider evidence |
| Payment | succeeded | partially_refunded, refunded | Successful cumulative refund |
| Refund | created | pending, failed, cancelled | Provider acceptance/rejection |
| Refund | pending | succeeded, failed | Final event/query |
| Subscription | trialing | active, expired, cancelled | First success or trial policy |
| Subscription | active | past_due, cancelling, cancelled | Renewal/cancellation policy |
| Subscription | past_due | active, expired, cancelled | Recovery or grace end |
| Subscription | cancelling | active, expired | Reversal before end or period end |

Invalid transitions are retained as evidence, counted, and investigated; they do not mutate current state. Use object version first and provider occurrence time second when ordering events.

