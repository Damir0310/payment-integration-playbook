# Reconciliation Incident Examples

## Success without activation

Five payments succeeded during a queue outage, but entitlement events were not consumed. Finance evidence was correct; product access was not. Response: replay the durable outbox, verify unique activation, notify affected users, and alert on success-to-activation latency.

## Duplicate successful order

A client used two different idempotency keys after a slow redirect. Both attempts succeeded. Response: freeze fulfillment duplication, validate the intended purchase, issue an approved refund, and add a unique successful-effect guard per order.

## Provider-only payment

A provider success existed but the local API response was lost before the provider ID was stored. The merchant reference enabled recovery. Response: link under dual review, apply normal transition logic, and persist the remote identifier before returning future responses.

Each incident records customer/value impact, timeline, evidence, containment, correction, root cause, control gap, owner, and due date.

