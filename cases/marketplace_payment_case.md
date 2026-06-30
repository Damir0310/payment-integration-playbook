# Case: Marketplace Payment

**Context/problem:** A digital-services marketplace needs buyer payment initiation, status, seller payout readiness, refunds, and admin visibility.  
**Stakeholders:** Buyers, sellers, marketplace operations, support, finance, engineering, QA.  
**Scope:** Hosted buyer payment, order confirmation, delivery evidence flag, payout-readiness state, full/partial refund, reconciliation. **Out of scope:** Executing seller payouts, tax, identity verification.

**Key requirements:** Amount is server-owned; buyer success does not automatically mean seller payout-ready; one order fulfillment effect; refund reduces payable amount; admin timeline links order/payment/refund.

**User stories:** As a buyer, I see confirmed status. As a seller, I see when funds are eligible—not promised settled. As finance, I can reconcile payable value.

**Flow:** create order → PayBridge checkout → signed success → fulfill order → mark delivery/policy checks → payout ready; refund can reduce or clear readiness.

**Metrics:** checkout success, paid-to-ready time, refund value, readiness exceptions, mismatches. **Risks:** premature payout readiness, duplicate success, delivery dispute, concurrent refund. **Outcome:** separated buyer-payment and seller-payable logic with auditable operations.

