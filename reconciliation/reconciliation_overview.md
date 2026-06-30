# Reconciliation Overview

Reconciliation compares independently sourced internal records with PayBridge reports for the same business date, timezone, currency, and scope. It detects records that delivery paths and dashboards can miss.

1. Import the immutable provider report with source checksum and row lineage.
2. Normalize identifiers, minor-unit amounts, currency, and status mapping.
3. Match primarily by provider payment ID, secondarily by controlled business references.
4. Classify missing, duplicate, amount, currency, status, refund, and entitlement differences.
5. Auto-resolve only approved deterministic cases; route the rest with owner and severity.
6. Record evidence, correction, approver, and closure time.

Daily completeness, mismatch count/value, oldest unresolved item, and recurrence by cause form the operational control.

