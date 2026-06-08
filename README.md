# db-postgres

PostgreSQL assets — the transactional source of truth.

- `init/*.sql` — runs once on first container init (mounted at `/docker-entrypoint-initdb.d`).
  Only bootstraps extensions; it does **not** define the application schema.

The application schema and tenant Row-Level Security are owned by **Flyway** migrations in
`backend/src/main/resources/db/migration` (`V1__core_schema.sql`, `V2__seed_dev.sql`), applied
by the backend on boot.

This same Postgres instance also hosts Temporal's `temporal` / `temporal_visibility` databases,
created automatically by the `temporal` (auto-setup) container — do not pre-create them here.
