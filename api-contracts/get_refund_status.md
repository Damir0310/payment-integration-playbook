# Get Refund Status

**Purpose:** Retrieve the authoritative state of an asynchronous refund.  
**Endpoint:** `GET /v1/refunds/{refund_id}`

## Headers

Authorization and correlation ID are required. No request body.

## Response — `200 OK`

```json
{
  "refund_id":"ref_pb_201",
  "payment_id":"pay_pb_8f21",
  "amount":1200,
  "currency":"USD",
  "status":"succeeded",
  "failure":null,
  "updated_at":"2026-07-02T08:12:04Z"
}
```

Validate the identifier and merchant scope. Failures include `404 refund_not_found`, `429 rate_limited`, and `503 provider_unavailable`. A successful query may repair local state through the normal transition service; it must not bypass audit or entitlement adjustment rules. QA should verify tenant isolation, status progression, and reconciliation-driven resync.

