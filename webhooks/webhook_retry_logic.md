# Webhook Retry Logic

PayBridge retries when the receiver times out or returns a non-2xx response. Example schedule: immediate, 1 minute, 5 minutes, 30 minutes, 2 hours, 8 hours, then 24 hours, with jitter and a maximum delivery window.

Receiver rules:

- Return `2xx` only after authenticity checks and durable inbox persistence.
- Return `400` for structurally invalid payloads and `401/403` for invalid authenticity; alert because retries may not help.
- Return `5xx` for temporary inability to persist, allowing provider retry.
- Retry internal processing separately with exponential backoff; after the bounded limit, move to manual review/dead-letter storage.
- Provide an audited replay action that reuses the original event ID and therefore remains idempotent.

Monitor delivery age, inbox-to-processed latency, attempts, dead-letter count, and the oldest unprocessed event.

