# Integration Principles

1. **Keep a single commercial source of truth.** Calculate price server-side from a versioned offer; never trust a client-submitted amount.
2. **Treat remote calls as uncertain.** A timeout is an unknown result, not a failure. Query by idempotency key or payment ID before creating another charge.
3. **Design every command for retries.** Use scoped idempotency keys and persist request fingerprints.
4. **Separate provider and internal states.** Store the raw provider status and map it explicitly to a stable product state.
5. **Make events durable before processing.** Verify and persist the webhook, then acknowledge and process asynchronously.
6. **Expect duplicates and reordering.** Deduplicate by event ID and reject stale state transitions.
7. **Separate money from access.** Payment success can trigger entitlement activation, but subscription access needs its own state and dates.
8. **Keep an immutable audit trail.** Record commands, responses, events, actor, timestamps, and correlation IDs; redact sensitive data.
9. **Reconcile independently.** Webhooks improve timeliness; provider reports provide a separate completeness check.
10. **Build observability into the contract.** Structured logs and metrics must carry internal, provider, and correlation identifiers.
11. **Minimize sensitive data.** Prefer hosted payment pages or tokenized methods and never log authentication secrets.
12. **Provide operational escape hatches.** Define safe replay, resync, manual-review, and compensation procedures with authorization and audit.

## Decision test

For each flow, ask: What if the request is repeated, the response is lost, the webhook arrives twice, events arrive out of order, or the provider and product disagree tomorrow? A complete design answers all five.

