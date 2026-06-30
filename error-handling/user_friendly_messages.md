# User-Friendly Messages

| Situation | Message | Avoid |
|---|---|---|
| Generic decline | “We couldn’t complete the payment. Check your details or try another method.” | Claiming a specific issuer reason not confirmed |
| Insufficient funds | “The payment was declined. Try another payment method.” | Shaming or exposing balance assumptions |
| Expired method | “Your payment method has expired. Add a current method to continue.” | Raw provider codes |
| Processing | “We’re confirming your payment. Don’t submit it again.” | “Failed” after a timeout |
| Delayed renewal | “We couldn’t renew your plan. Update payment details by {date} to keep access.” | Vague urgency without a date |
| Refund pending | “Your refund is being processed. Bank processing time may vary.” | Guaranteed arrival date |
| Refund rejected | “We couldn’t complete the refund automatically. Support will review it.” | Provider internals |

Messages should be actionable, localizable, accessible, and paired with a correlation/reference ID when support may be needed.

