# Daily Reconciliation Checklist

- [ ] Confirm report date, timezone, merchant account, currencies, and file checksum.
- [ ] Confirm import row count and totals against provider control totals.
- [ ] Check duplicate provider IDs and malformed identifiers.
- [ ] Compare missing-on-provider and missing-internal populations after the late-arrival window.
- [ ] Compare amount, currency, and normalized status.
- [ ] Check duplicate successful payments per order.
- [ ] Check successful subscription payments without active entitlement.
- [ ] Check failed renewals with active access beyond grace policy.
- [ ] Check refund totals and in-flight refund age.
- [ ] Assign severity and owner; preserve query/report evidence.
- [ ] Perform approved resync or compensating action with audit trail.
- [ ] Verify alerts clear and close only with root cause and prevention action.

