# Stakeholder Discovery Questions

## Product and commercial

- Which products, countries, currencies, payment methods, taxes, discounts, and price versions are in scope?
- When is an order considered paid, and exactly when does access begin and end?
- Are trials card-required? How are upgrades, downgrades, proration, and cancellation timed?

## Finance and operations

- Which provider report is financial truth, at what cutoff and timezone?
- Who owns missing records, amount differences, fees, refunds, disputes, and settlement delays?
- What refund limits, approval tiers, reason codes, and evidence are required?

## Engineering and architecture

- What stable identifiers link user, order, invoice, payment, refund, subscription, and provider objects?
- How will unknown outcomes, duplicates, event reordering, queue failure, and provider outage be handled?
- Which service owns state mapping and which operations must be atomic?

## QA and release

- Can the sandbox simulate every success, decline, timeout, delayed webhook, duplicate, and refund state?
- What production smoke test is safe, and how is test data clearly identified and reversed?
- What are rollback and feature-disable criteria?

## Support, security, and compliance

- What can each admin role view or change? Which actions need dual approval?
- What data is forbidden in logs and analytics? How are secrets rotated?
- What customer messages, escalation paths, and response times apply to each failure class?

Record answers with owner, decision date, evidence, and unresolved follow-up—not only meeting notes.

