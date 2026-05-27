# CLAUDE.md — corporate Claude Code instructions

Use corporate skills from `.claude/skills`.

## Always-on rules

- Do not add secrets or PII to code, logs, docs, tests, snapshots, or planning files.
- Do not disable local auth during Keycloak migration without feature flags and rollback.
- Do not remove local user roles during SSO migration.
- Do not use backend-upload for files; production upload uses presigned URLs.
- Do not run destructive Docker commands across all containers.
- Do not use `drizzle-kit push` in production.
- Before dependency updates, use freshness verification.

For multi-step tasks, create/update `.ai/task_plan.md`, `.ai/findings.md`, `.ai/progress.md` unless the user asks not to.
