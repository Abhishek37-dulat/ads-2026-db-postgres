-- Runs once on first container init (as the relay superuser against the relay database).
-- The application schema itself is owned by Flyway (backend/src/main/resources/db/migration);
-- this only ensures the extensions Flyway relies on are present.
CREATE EXTENSION IF NOT EXISTS pgcrypto;
