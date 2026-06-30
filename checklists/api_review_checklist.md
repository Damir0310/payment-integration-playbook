# API Review Checklist

- [ ] Business purpose and owning system are explicit.
- [ ] Authentication, authorization, tenant scope, and rate limits are defined.
- [ ] Money uses integer minor units plus validated ISO currency.
- [ ] Required/optional fields, formats, limits, and unknown fields are specified.
- [ ] Create commands define idempotency scope, lifetime, and body conflict behavior.
- [ ] Timeout and unknown-outcome recovery are documented.
- [ ] Responses expose stable internal codes and correlation IDs, not secrets.
- [ ] State mappings and transition guards are versioned.
- [ ] Pagination/query semantics and backward compatibility are stated where relevant.
- [ ] Contract tests cover success, validation, concurrency, duplicates, and provider failure.

