# Payment Integration Overview

A payment integration connects a product's checkout, orders, subscriptions, finance records, and support tools to a provider that can authorize and move money. The product remains responsible for the commercial intent and customer access; the provider supplies payment capabilities and external financial evidence.

## Typical interaction

1. The product creates an internal order with an immutable amount and currency.
2. Its backend sends PayBridge a payment request with an idempotency key.
3. PayBridge returns a payment identifier and a next action, such as a hosted checkout URL.
4. The customer completes or abandons the provider-controlled step.
5. PayBridge sends a signed webhook with the outcome.
6. The product validates, stores, and idempotently applies the event.
7. A status query and later reconciliation resolve missing or inconsistent evidence.

## API requests versus webhooks

| API request | Webhook |
|---|---|
| Product initiates it | Provider initiates it |
| Useful for commands and current-state queries | Useful for asynchronous state changes |
| A timeout means the outcome may be unknown | Delivery may be delayed, duplicated, or reordered |
| Caller controls retries | Receiver controls acknowledgement and event processing |

An API response that says `processing` is not payment confirmation. Customer access should be granted only on the product's defined confirmed state, normally after authoritative provider evidence.

## System responsibilities

- **Product backend:** validates price, owns orders and entitlements, maps provider states, keeps an audit trail.
- **Provider adapter:** translates internal commands to provider contracts and normalizes responses.
- **Webhook receiver:** verifies authenticity, persists events, acknowledges quickly, and dispatches processing.
- **Reconciliation job:** compares internal records with provider reports or APIs.
- **Admin tooling:** exposes safe search, timelines, retry/replay controls, and manual-review queues.

The integration is reliable when an operator can explain every material payment using both product and provider evidence.

