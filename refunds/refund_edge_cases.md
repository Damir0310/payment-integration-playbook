# Refund Edge Cases

- Full and partial refunds submitted concurrently: reserve balance atomically.
- API timeout after provider acceptance: query by merchant refund ID before resubmission.
- Success webhook arrives before create response: upsert by stable refund ID and link safely.
- Refund succeeds after subscription cancellation: update financial state without duplicating entitlement effects.
- Provider reports a different amount/currency: quarantine, do not auto-apply, alert finance.
- Original payment is disputed while refund is pending: pause unsupported actions and follow provider policy.
- Local status remains pending after provider success: reconciliation uses the state service and audit trail.
- Customer requests refund beyond policy: record decision; do not falsify a technical provider failure.
