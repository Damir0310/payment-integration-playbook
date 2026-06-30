# Subscription Test Cases

| ID / priority | Preconditions | Steps | Expected result |
|---|---|---|---|
| SUB-001 / P0 Renewal | Active, due subscription | Run billing; confirm payment | One invoice/charge; period advances once. |
| SUB-002 / P0 Expiration | Past due; grace ended | Run expiry job | Status expired, access removed once, notification sent. |
| SUB-003 / P0 Grace recovery | Soft decline in grace | Deliver success on retry | Active restored; future retries cancelled. |
| SUB-004 / P0 Cancel at end | Active paid period | Cancel; reach period end | No renewal; access lasts through end then expires. |
| SUB-005 / P1 Duplicate scheduler | Due period | Run two workers concurrently | Unique invoice and one provider command. |
| SUB-006 / P1 Hard decline | Active due subscription | Return expired-card result | No blind retries; method-update message shown. |

