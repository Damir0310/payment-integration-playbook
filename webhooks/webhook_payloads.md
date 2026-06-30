# Webhook Payloads

## Payment success

```json
{
  "event_id": "evt_demo_9001",
  "type": "payment.succeeded",
  "occurred_at": "2026-07-01T09:02:11Z",
  "api_version": "2026-01-01",
  "data": {
    "payment_id": "pay_pb_8f21",
    "merchant_order_id": "ord_1042",
    "status": "succeeded",
    "amount": 4900,
    "currency": "USD",
    "object_version": 4
  }
}
```

## Refund failure

```json
{
  "event_id": "evt_demo_9020",
  "type": "refund.failed",
  "occurred_at": "2026-07-02T08:10:00Z",
  "api_version": "2026-01-01",
  "data": {
    "refund_id": "ref_pb_201",
    "payment_id": "pay_pb_8f21",
    "status": "failed",
    "amount": 1200,
    "currency": "USD",
    "failure": {"code": "refund_rejected", "category": "non_retryable"},
    "object_version": 2
  }
}
```

Required envelope fields are event ID, type, occurrence time, version, and data. Parsers should tolerate unknown additive fields while strictly validating identifiers, money, currency, and supported schema versions.

