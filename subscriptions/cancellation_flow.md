# Cancellation Flow

Support end-of-period and immediate cancellation as explicit modes. End-of-period sets `cancelling` and retains access through `current_period_end`; immediate cancellation revokes access under policy and may start a separately approved refund.

**User story:** As a subscriber, I want confirmation of when billing and access stop.

**Acceptance criteria:** Given an active plan, when end-of-period cancellation is confirmed, then no future renewal is created and access end date is displayed. Given cancellation is reversed before period end, then status returns to active without changing the paid dates. Given cancellation races with renewal, then the documented cutoff determines whether the new period is charged and the timeline explains the outcome.

Edge cases: pending refund, annual downgrade, already past due, marketplace entitlement dependencies. Admins see initiator, mode, reason, effective date, notification, and related refund; cancellation must be idempotent.

