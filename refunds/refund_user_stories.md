# Refund User Stories

1. **Duplicate payment:** As support, I want to refund the unintended duplicate so the customer retains one valid purchase. Given two verified successes for one order, when the authorized duplicate is selected, then a full idempotent refund is created and the retained entitlement is unchanged.
2. **Plan downgrade:** As billing operations, I want to return the approved price difference. Given USD 12.00 is approved and available, when submitted, then a partial refund is tracked asynchronously.
3. **Rejected refund:** As support, I want a clear task when PayBridge rejects a refund. Given a final failure, then reserved balance is released and the original reason/evidence remains visible.
4. **Lost internal update:** As finance, I want reconciliation to repair a provider-successful refund. Given provider success and local pending status, when resync runs, then normal transition logic marks success once and audits the source.

