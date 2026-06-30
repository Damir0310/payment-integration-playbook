# Partial Refunds

Use partial refunds for a documented portion of delivered value, such as a plan downgrade adjustment. Available amount is `captured_amount - successful_refunds - reserved_pending_refunds`.

Example: USD 49.00 captured, USD 12.00 pending refund, USD 10.00 later requested. The second request sees USD 37.00 available before it reserves USD 10.00. Concurrent requests must lock the payment or use an atomic conditional update.

Rounding uses integer minor units and an explicit allocation rule. The ledger/audit trail keeps every refund object; never rewrite the original charge amount. Customer communication states the refunded amount and original payment reference.

