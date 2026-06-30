# Webhook Security

- Accept HTTPS only and maintain an explicit endpoint inventory.
- Verify the provider's documented signature over the exact raw body before JSON transformation.
- Enforce a reasonable signed-timestamp tolerance to limit replay exposure while allowing clock skew.
- Retrieve verification material from managed secret storage; support overlapping keys during rotation.
- Compare signatures with a timing-safe library function.
- Authenticate network origin only as an additional signal, not as the sole control.
- Limit body size, content type, request rate, parsing depth, and processing time.
- Never log signatures, authorization values, payment credentials, or unnecessary personal data.
- Apply least privilege to inbox, replay, and admin actions, and audit every replay.
- Alert on signature failures, timestamp failures, anomalous volume, and repeated payload-hash conflicts.

The exact cryptographic algorithm and header format must come from the selected provider's current official contract and a security review; fictional examples here contain no usable secrets.
