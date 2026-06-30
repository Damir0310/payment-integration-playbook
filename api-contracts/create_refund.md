# Create Refund

**Purpose:** Return all or part of a succeeded payment under an authorized business decision.  
**Endpoint:** `POST /v1/refunds`

## Headers

Authorization, JSON content type, idempotency key, and correlation ID are required.

## Request

```json
{
  "payment_id": "pay_pb_8f21",
  "amount": 1200,
  "currency": "USD",
  "reason": "plan_downgrade",
  "merchant_refund_id": "rfnd_internal_301"
}
```

## Response — `201 Created`

```json
{
  "refund_id":"ref_pb_201",
  "merchant_refund_id":"rfnd_internal_301",
  "payment_id":"pay_pb_8f21",
  "amount":1200,
  "currency":"USD",
  "status":"pending",
  "created_at":"2026-07-01T10:00:00Z"
}
```

Amount is positive, uses the original currency, and cannot exceed the unrefunded captured balance including in-flight refunds. Reason and authorized actor are required internally. Success is asynchronous and does not immediately mark funds returned. Failures: `404 payment_not_found`, `409 refund_exceeds_available`, `422 payment_not_refundable`, `503 provider_unavailable`. QA must test concurrent partial refunds, a lost response, and a provider rejection.

