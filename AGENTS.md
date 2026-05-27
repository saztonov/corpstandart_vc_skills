# AGENTS.md — corporate agent instructions

Use corporate skills from `.agents/skills` when working with this repository.

## Working agreements

- Start non-trivial tasks with `corp-task-intake`.
- Use `corp-planning` for long tasks.
- Use `corp-freshness-check` before adding/upgrading dependencies.
- Use `corp-no-secrets` for all changes.
- Use `corp-pr-review` before finalizing.
- For auth/DB/deploy/files/secrets/PII changes, require human review.

## Stack

- Backend: Node.js + TypeScript + Fastify.
- Frontend: React + TypeScript + Ant Design 5.
- DB: Yandex Managed PostgreSQL.
- ORM/migrations: Drizzle ORM + SQL-first migrations.
- Auth: Keycloak + AD; contractors are Keycloak local users.
- Files: S3-compatible storage via presigned URLs.
- Runtime: Docker Compose.
- Observability: Sentry SaaS, Yandex Monitoring/Managed Prometheus, Cloud Logging/Monium Logs.
