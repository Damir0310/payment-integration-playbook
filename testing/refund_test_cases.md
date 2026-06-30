# Refund Test Cases

| ID / priority | Preconditions | Steps | Expected result |
|---|---|---|---|
| REF-001 / P0 Success | USD 49 successful/unrefunded; authorized user | Request USD 49, send success event | Refund succeeded; payment refunded; audit/customer record correct. |
| REF-002 / P0 Failure | Refundable payment; provider rejects | Submit and deliver failure | Refund failed, reserved balance released, review task created. |
| REF-003 / P0 Partial | USD 49 available | Refund USD 12 | Payment partially refunded; USD 37 remains. |
| REF-004 / P0 Over limit | USD 12 pending on USD 49 | Request USD 40 | Rejected before provider call. |
| REF-005 / P1 Duplicate | Existing merchant refund ID | Repeat identical request | One provider refund and original response. |

