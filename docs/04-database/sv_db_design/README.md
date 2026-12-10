# Sao Viet Travel AI - Database Design & ERD v1.0

Document ID: SVTA-DB-001. Date: 2026-12-07.

This is a reviewable database design and reference implementation package, not a deployed application. It preserves the approved Phase 1 scope: Travel CMS, internal AI Studio and lead capture. It adds no booking, payments, customer accounts, vector database or advanced AI cost estimation.

## Validation status

- Static checks performed: 40 tables, 480 columns, 105 foreign keys, 17 enums; all FK targets have compatible types and a corresponding primary/unique key.
- Eight ERD views and their editable sources are included. Grouped diagrams intentionally omit some provenance/secondary edges; `full_schema.mmd` and the catalog enumerate all relationships.
- PostgreSQL execution, Prisma CLI validation/generation, schema drift, migrations, integration tests, concurrency tests and backup restoration have **NOT** been executed in the authoring environment. The test plan is not a pass report.
- Compatibility target: PostgreSQL 17 and Prisma ORM 7.x. Select and pin the exact supported patch versions in the application repository before execution. Do not interpret this as a recommendation to install an unpinned latest major release.

## Files

- `prisma/schema.prisma`: mapped models, relations, scalar types and standard indexes.
- `prisma/migrations/202612070001_initial/migration.sql`: enums, tables, CHECK constraints, foreign keys and ordinary indexes.
- `prisma/migrations/202612070002_integrity/migration.sql`: partial unique indexes, revision/child/pointer/lead integrity triggers, public allowlist views and immutable media/slug metadata.
- `prisma.config.ts`: Prisma 7 CLI configuration. The direct migration URL comes from the environment.
- `.env.example`: placeholders only; never commit real credentials.
- `sql/seed_reference.sql`: three internal roles and disabled live-feature settings. No active staff login.
- `sql/seed_demo.sql`: three draft tours, two fictional journey drafts, two post drafts and disabled fixture users. Restricted to explicitly enabled development/test/staging databases.
- `sql/transaction_patterns.sql`: separate parameterized snippets for integration into NestJS. **Not a single executable SQL batch.**
- `sql/smoke_checks.sql`: runtime catalog assertions to run after both migrations; not an integration test suite.
- `erd/`: overview and seven domain diagrams in SVG/PNG/DOT; domain Mermaid sources plus complete schema Mermaid. Diagram arrows show FK cardinality, not UML use-case include/extend.
- `docs/model_catalog.json`, `docs/data_dictionary.md`: complete column definitions, keys, FK actions, checks and indexes.
- `docs/traceability.json`: mapping to the existing UC, AD and backlog identifiers.
- `tests/test_plan.json`: 26 proposed runtime/application test scenarios, all marked NOT_RUN.
- `tests/static_review.json`: actual static structural review.
- `tests/static_check.py`: repeatable structural checks, does not connect to a database.

## Application integration

Put these files under a database package or backend-owned directory in the approved pnpm monorepo. Do not expose DATABASE_URL, DIRECT_DATABASE_URL or AI keys through Next.js public environment variables. Use a PostgreSQL driver adapter for the Prisma 7 runtime client; the NestJS database module and dependencies are not included here. Use the repository's pinned Prisma 7 CLI with the explicit config path.

```sh
# First install the project's exact, reviewed Prisma 7.x versions, pg,
# the PostgreSQL adapter, dotenv and the existing TypeScript toolchain.
# Copy .env.example locally and replace placeholders; never commit .env.
pnpm exec prisma validate --config ./prisma.config.ts
pnpm exec prisma generate --config ./prisma.config.ts
pnpm exec prisma migrate deploy --config ./prisma.config.ts
psql "$DIRECT_DATABASE_URL" -v ON_ERROR_STOP=1 -f sql/smoke_checks.sql
psql "$DIRECT_DATABASE_URL" -v ON_ERROR_STOP=1 -f sql/seed_reference.sql
python tests/static_check.py
```

The base DDL and custom SQL migration together are the schema contract. `prisma db push` is not a replacement: it does not maintain the required custom triggers and views. Review migration drift after a sandbox roundtrip. Do not rewrite an already released migration; add a corrective migration instead.

Alternative for a throwaway SQL-only sandbox: apply the two migration.sql files using psql in timestamp order, then run the smoke checks. Do not apply the SQL manually and subsequently rerun the same migrations with Prisma against that database. A manually initialized database needs a separate, reviewed migration-baselining procedure before use with Prisma.

```sh
# Demo only. Database name must end with _dev, _test or _staging.
PGOPTIONS="-c svta.allow_demo_seed=yes" psql "$DIRECT_DATABASE_URL" \
  -v ON_ERROR_STOP=1 -f sql/seed_demo.sql
```

Fixture users are disabled and have non-login placeholder hashes. Bootstrap a real Admin through a one-time controlled setup using a password hashing implementation in the backend, then revoke setup access. Never activate a fixture account with its placeholder password_hash.

Demo content is deliberately not publish-ready. It lacks verified media and approval evidence. Production public views exclude `is_demo=true`; test publication using controlled isolated fixtures or an explicitly gated staging-only demo projection. Never turn fictional journeys into claimed customer evidence on production.

## Essential service responsibilities

Database constraints do NOT implement authentication, all authorization or all publication validation.

1. Derive actor identity from a validated session. Apply RBAC and object policy on every read/write. `created_by` is provenance, not an approved ownership policy.
2. Every revision child mutation must first CAS the parent `edit_version` and reset factual/price verification as appropriate, in the same transaction. A trigger checks editable state and locks the parent, but does not automatically increment the parent version.
3. Publication must validate complete itinerary, real facts, accepted warnings, media rights, consent, sanitized HTML and manually confirmed price; lock root then revision, swap the pointer and write audit/outbox atomically.
4. Restoring archived content clones a new DRAFT; never mutate an already published snapshot. Historical PUBLISHED rows are not all public: only the root's current pointer is.
5. AI calls occur outside DB transactions. Reserve quota for each attempt before dispatch. Unknown/time-out outcomes must not be blindly retried or automatically refunded. Provider quota is separate from the internal counter.
6. The application must prevent the last active Admin from being removed/disabled through a serialized transaction or advisory lock. This is not implemented by a SQL trigger here.
7. Protect privacy notices and consent evidence from semantic rewriting. Create a new notice/evidence record for changed terms; only authorized activation/revocation metadata may change. Define retention/anonymization before real lead capture.
8. Serialize role changes/session revocation using `auth_version`; public lead endpoints must not accept a caller-controlled `is_demo`, actor, status or assigned_to value.
9. Join nested itinerary/media/testimonial queries to the authorized current public view/revision. Never return raw revision rows. Cache invalidation must not expose archived content or revoked consent.
10. Lead acceptance, initial/status event, redacted audit and idempotency result must commit together. The deferred event constraint applies even to initial NEW lead inserts.

## Operations and unresolved decisions

The owner still needs to approve Operator draft deletion, object ownership policy, exact AI model/quota, real-data retention, production infrastructure and runtime versions. Free provider tier is a development preference, not a guaranteed production capability. Live AI and real lead capture remain disabled in the reference seed.

Use separate migration and runtime DB roles. Review managed-provider privileges, connection pooling and TLS. Runtime should have no DDL/superuser permission. Migration SQL does not create cloud-specific login roles or configure backups. Audit and privacy evidence are restricted, not public.

RPO 24h / RTO 8h / daily backup with seven-day retention are inherited acceptance targets, not measured results. Database backup does not include object-storage image binaries. Test a combined restore and record actual timings before launch.

## Technical references (checked 2026-12-07)

- PostgreSQL 17 constraints: https://www.postgresql.org/docs/17/ddl-constraints.html
- Prisma 7 config: https://www.prisma.io/docs/orm/v7/reference/prisma-config-reference
- Prisma 7 runtime/adapter: https://www.prisma.io/docs/orm/v7
- Custom SQL migrations: https://www.prisma.io/docs/orm/v7/prisma-migrate/workflows/unsupported-database-features
