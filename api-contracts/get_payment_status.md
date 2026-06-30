# Get Payment Status

**Purpose:** Obtain the current PayBridge state for support, polling, or resynchronization.  
**Endpoint:** `GET /v1/payments/{payment_id}`

## Headers

`Authorization: Bearer <fictional-token>`, `X-Correlation-ID: cor_01JEXAMPLE`

## Request

No body. `payment_id` must match `^pay_[A-Za-z0-9_-]{4,64}$`.

## Response — `200 OK`

```json
{
  "payment_id": "pay_pb_8f21",
  "merchant_order_id": "ord_1042",
  "status": "succeeded",
  "amount": 4900,
  "currency": "USD",
  "failure": null,
  "updated_at": "2026-07-01T09:02:11Z"
}
```

Success returns an authoritative snapshot. Failures include `401 unauthorized`, `404 payment_not_found`, `429 rate_limited`, and `503 provider_unavailable`. Do not let polling create product-side state regression; apply the same transition rules as webhook processing. QA should cover missing IDs, tenant isolation, rate limits, stale local state, and a status that changes between two reads.

