# Case: Refund and Dispute Operations

**Context/problem:** Support and finance need consistent handling for refunds, partial refunds, duplicate charges, and disputed payments.  
**Stakeholders:** Customers, support, finance, operations, product, engineering.  
**Scope:** Eligibility, approval, full/partial provider refund, asynchronous status, duplicate-charge handling, dispute visibility. **Out of scope:** Legal advice and provider-specific representment.

**Key requirements:** Refundable balance is atomic; reasons/approvals are audited; rejection creates review; duplicate success retains one intended purchase; disputes are tracked separately from refunds.

**User stories:** As support, I can request an approved refund with a clear outcome. As finance, I can see cumulative refunded/disputed value and evidence.

**Flow:** verify payment/customer request → policy and approval → reserve balance → create idempotent refund → process webhook/query → communicate → reconcile. A dispute freezes incompatible automation and follows provider policy.

**Metrics:** refund rate/reasons, completion time, rejection, duplicate-charge refunds, dispute rate. **Risks:** over-refund, refund plus duplicate compensation, false success after timeout, missing local update. **Outcome:** consistent customer resolution and financial records that remain explainable.
