# Security

## External skills

External skills are not trusted by default.

Before installing an external skill:

1. Read `SKILL.md`.
2. Review scripts/hooks.
3. Check network access.
4. Check file writes.
5. Check for instructions to read `.env`, SSH keys, tokens, cookies.
6. Pin commit/tag.
7. Add review file.
8. Use corporate wrapper.
9. Update `manifests/external-skills.lock.json`.

## Secrets

Never commit:

- `.env`;
- tokens;
- cookies;
- private keys;
- production connection strings;
- presigned URLs;
- screenshots/traces with PII.

## High-risk areas

Require human review for:

- auth/Keycloak;
- DB migrations;
- deployment;
- files/S3;
- email/security notifications;
- logging/Sentry/PII;
- external dependencies;
- external skills.
