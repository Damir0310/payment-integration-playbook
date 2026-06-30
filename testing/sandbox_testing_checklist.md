# Sandbox Testing Checklist

- [ ] Use fictional users and provider-issued sandbox methods only.
- [ ] Confirm environment, merchant account, currency, and callback URLs.
- [ ] Exercise success, hard/soft decline, timeout, cancellation, and required action.
- [ ] Repeat commands with same and conflicting idempotency payloads.
- [ ] Deliver valid, invalid, duplicate, delayed, reordered, and unknown webhooks.
- [ ] Test full, partial, excessive, concurrent, failed, and lost-response refunds.
- [ ] Test trial conversion, renewal, grace recovery, expiration, and cancellation race.
- [ ] Verify logs redact secrets and unnecessary personal data.
- [ ] Verify dashboards, alerts, dead-letter/replay, and reconciliation import.
- [ ] Record expected vs actual evidence with correlation IDs; remove test schedules after completion.

