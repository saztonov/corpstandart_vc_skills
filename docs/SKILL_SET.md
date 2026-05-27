# Final skill set

## Global
- corp-task-intake — Use at the start of any coding task to inspect project structure, detect stack, classify risk, and choose relevant corporate skills.
- corp-planning — Use for long or multi-step tasks to maintain task_plan.md, findings.md, and progress.md without leaking secrets or PII.
- corp-tdd — Use when implementing business logic, auth, DB, jobs, or bugfixes: write a failing test first when practical, then implement minimal code.
- corp-debugging — Use for bugs and failing tests: reproduce, isolate, form hypotheses, test them, fix, and add regression coverage.
- corp-safe-refactor — Use for refactoring without behavior changes: preserve public API, add equivalence checks, keep diff scoped, and avoid unrelated rewrites.
- corp-git-worktree — Use for parallel tasks across portals or long migrations: create isolated git worktrees, avoid branch switching conflicts, and keep work scoped.
- corp-freshness-check — Use before adding or upgrading dependencies, runtimes, SDKs, or managed services; verify official docs, changelog, security advisories, and compatibility.
- corp-no-secrets — Use for all tasks: prevent secrets, PII, tokens, cookies, and presigned URLs from entering code, logs, tests, snapshots, prompts, or docs.

## Project
- corp-backend-fastify — Use when writing Fastify backend code in Node.js/TypeScript: routes, validation, auth guards, logging, errors, health checks.
- corp-frontend-react-antd — Use when writing React + TypeScript + Ant Design frontend code: pages, forms, API calls, route guards, Sentry, and presigned upload UI.
- corp-keycloak-oidc — Use when integrating a portal with Keycloak/OIDC: redirect login, callback, JWT verification, roles, feature flags, and rollback.
- corp-user-identity-linking — Use when linking Keycloak identities to existing portal users so local roles and object permissions are preserved.
- corp-db-drizzle-postgres — Use for Yandex Managed PostgreSQL + Drizzle SQL-first migrations: safe migrations, schema sync, connection budget, and query review.
- corp-postgres-zero-downtime — Use for production PostgreSQL schema changes requiring rolling-deploy compatibility, concurrent indexes, batch backfills, or destructive changes.
- corp-jobs-outbox — Use for PostgreSQL-based jobs and transactional outbox with retries, locks, idempotency, and multi-VM workers.
- corp-files-presigned-s3 — Use for S3-compatible file upload/download: upload sessions, presigned URLs, object keys, file records, processing jobs, and soft delete.
- corp-email-ses-postbox — Use for transactional email: Amazon SES as primary provider, Yandex Postbox as allowed alternative, templates, audit, bounce/complaint handling.
- corp-observability — Use for logs, metrics, Sentry, uptime, dashboards, and alerts using managed/SaaS-first observability.
- corp-testing — Use to choose and write the right tests: unit, integration, auth, migration, contract, Playwright E2E, smoke, and regression checks.
- corp-deploy-compose — Use for Docker Compose production deployment: build image, push to registry, apply migrations once, rolling update VM by VM, health gates, and report.
- corp-no-neighbor-damage — Use when changing deployment/runtime on shared VM: ensure a portal deploy cannot affect neighboring portals or Keycloak.
- corp-security-review — Use for high-risk changes: auth, DB, files, email, secrets, deployment, PII, external integrations, or AI-generated code.
- corp-pr-review — Use before merging PRs, especially AI-generated changes: scope, tests, migrations, security, docs, rollback, and fake-test detection.
- corp-docs-runbooks — Use when changing behavior, env, deployment, auth, DB, files, email, or observability: update README, runbooks, env docs, API docs, and rollback notes.

## Optional
- corp-fastify-node-ts-expert — Use as a wrapper for external Fastify/Node/TypeScript expert skills; corporate standards override external advice.
- corp-webapp-testing-playwright — Use with webapp-testing/Playwright to test React portals, Keycloak login, forms, and presigned upload UI without production credentials or PII.
- corp-revamp-migrations — Use for large migrations such as Express→Fastify, CRA→Vite, JS→TS, or auth migration: audit, strategy, behavioral equivalence, staged rollout.
- corp-third-party-skill-review — Use before adopting any external skill from GitHub or marketplaces: audit source, scripts, hooks, network access, license, pin commit, and define allowed scope.