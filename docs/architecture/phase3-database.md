# Phase 3 database design

- One development Neon project, PostgreSQL 16, two logical databases. Use only synthetic data.
- Application service owns customers and applications. Credit service owns scores and immutable-by-convention assessment history. Application-generated UUIDs identify customers and applications across services; no cross-database FK.
- Customer identity_key is lower-case hex HMAC-SHA-256 over canonical document type and normalized document number, with a server-only secret. Phase 4 will implement this. Never store raw document numbers, PINs or secrets in these tables. A stable secret and explicit canonicalization are required for lookup. The SQL test uses random synthetic keys, not real documents.
- Phase 4 must bound monetary values to NUMERIC(18,2) and update updated_at explicitly. Application request/response fields in the frontend contract are provisional. No browser-to-Postgres connection.
- Existing score wins, then card count >= 2, then salary. Unsupported scores are rejected. Score 50 requires more documents. The decision constraint validates consistent tuples, not the scoring algorithm. Credit history has unique application_id for deduplication; future service must implement atomic lookup/insert, transactional history and retry handling.
- Use migration owner credentials for DDL only; runtime least-privilege accounts will be provisioned in Phase 4. Neon Console-created roles may have elevated rights. Separate logical databases alone do not enforce access isolation.
- Flyway 11.7.2 matches the managed version in Spring Boot 3.5.16; do not edit V1 after it has been applied. Add V2 instead. The Spring Boot service will use the same db/migration directory.
- Verification SQL runs in a transaction and rolls back fixtures. It is not a permanent seed. Test against a development database only.
- Card number issuance, PIN verification, authentication and audit records are outside Phase 3.
