# Create Payment

**Purpose:** Create one PayBridge payment attempt for an existing internal order.  
**Endpoint:** `POST /v1/payments`

## Headers

`Authorization: Bearer <fictional-token>`, `Content-Type: application/json`, `Idempotency-Key: pay_ord_1042_attempt_1`, `X-Correlation-ID: cor_01JEXAMPLE`

## Request

```json
{
  "merchant_order_id": "ord_1042",
  "amount": 4900,
  "currency": "USD",
  "description": "Annual workspace plan",
  "customer": {"reference": "cus_demo_17", "email": "buyer@example.test"},
  "return_url": "https://app.example.test/payments/return",
  "metadata": {"product_code": "workspace_annual"}
}
```

## Response — `201 Created`

```json
{
  "payment_id": "pay_pb_8f21",
  "merchant_order_id": "ord_1042",
  "status": "requires_action",
  "amount": 4900,
  "currency": "USD",
  "next_action": {"type": "redirect", "url": "https://checkout.paybridge.example/session/demo_8f21"},
  "created_at": "2026-07-01T09:00:00Z"
}
```

## Validation and behavior

- `amount` is an integer minor-unit value from 100 to 100000000; currency is supported and matches the order.
- `merchant_order_id`, customer reference, and return URL must belong to the authenticated merchant.
- The same idempotency key plus identical body returns the original logical result; a changed body returns `409 idempotency_conflict`.
- Success creates the internal attempt before the provider call, stores the provider ID, and returns the next action. It does not mark the order paid.
- Failures: `400 invalid_request`, `401 unauthorized`, `409 duplicate_or_conflict`, `422 unsupported_currency`, `503 provider_unavailable`.

**Developer/QA notes:** Treat timeouts as unknown; query by stored provider ID/idempotency key before retry. Test concurrent identical requests, body conflict, price tampering, and loss of the response after provider acceptance.

