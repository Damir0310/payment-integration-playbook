# Trial-to-Paid Flow

**Context:** Seven-day SaaS trial converts to USD 19/month with a stored provider token.

1. Create `trialing` subscription with fixed trial end and disclosed price.
2. Notify before billing; allow cancellation and payment-method update.
3. At trial end, create one invoice and idempotent payment for period 1.
4. On success, set `active` and the paid period dates; on failure, enter `past_due` and grace.

**User story:** As a trial user, I want clear billing timing so I can choose whether to continue.

**Acceptance criteria:** Given an uncancelled eligible trial, when the first charge succeeds, then exactly one paid period is activated. Given cancellation before the cutoff, when trial ends, then no charge is created and access expires. Given a failure, when grace begins, then the user sees the deadline and update action.

Edge cases: timezone cutoff, price changed during trial, deleted method, duplicate scheduler run. Admin view shows consent/offer version, trial dates, invoice, attempts, and notifications.

