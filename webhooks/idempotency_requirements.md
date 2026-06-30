# Idempotency Requirements

1. Enforce a unique database key on `(provider, event_id)`.
2. Store the request hash and raw payload reference before dispatch.
3. Process state change, business effect, event completion marker, and outbox message in one transaction where possible.
4. Protect fulfillment with a unique business key such as `(order_id, effect_type)`.
5. For duplicate event IDs with different payload hashes, quarantine and alert; do not overwrite evidence.
6. Compare object version or occurrence time and refuse stale state regression.
7. Make replays visible through attempt count, actor, reason, and timestamp.

Idempotency does not mean ignoring every repeated business object. A new event may legitimately report a later state for the same payment; event deduplication and state-transition validation solve different problems.

