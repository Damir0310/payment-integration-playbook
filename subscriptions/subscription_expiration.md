# Subscription Expiration

Expiration removes entitlement after a trial, paid period, or grace window ends. A scheduled job evaluates policy dates in UTC and rechecks for newer payment evidence immediately before mutation.

**User story:** As a product owner, I need access to end consistently when no valid paid period remains.

**Acceptance criteria:** Given past-due access beyond `grace_ends_at`, when no recovery succeeded, then status becomes `expired` and entitlement is revoked once. Given a late success arrived before the expiration transaction commits, when state is rechecked, then access remains active. Given expiration repeats, then no duplicate notifications or side effects occur.

Edge cases include offline sessions, multiple entitlements, manual extensions, and webhook delay. Admins need reason, effective time, last payment, grace history, and audited reactivation—not direct date editing.

