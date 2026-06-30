# Cancel Payment

**Purpose:** Stop a payment that has not reached a successful or irreversible processing state.  
**Endpoint:** `POST /v1/payments/{payment_id}/cancel`

## Headers

Authorization, JSON content type, idempotency key, and correlation ID are required.

## Request

```json
{"reason": "customer_abandoned_checkout"}
```

## Response — `200 OK`

```json
{"payment_id":"pay_pb_8f21","status":"cancelled","cancelled_at":"2026-07-01T09:05:00Z"}
```

`reason` must be an approved code. Only `created`, `pending`, and provider-permitted `requires_action` payments are cancellable. Repeating the same cancellation returns the cancelled result. Failures include `404 payment_not_found`, `409 payment_not_cancellable`, and `503 provider_unavailable`. Never convert a successful charge into a cancellation; use a refund. QA should race cancellation against a success webhook and confirm only the provider-confirmed terminal result is applied.

