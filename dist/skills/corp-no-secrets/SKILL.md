---
name: "corp-no-secrets"
description: "Use for all tasks: prevent secrets, PII, tokens, cookies, and presigned URLs from entering code, logs, tests, snapshots, prompts, or docs."
---

# No secrets and no PII leakage

## Запрещено

- production `.env`;
- реальные DB URLs;
- private keys;
- JWT/access/refresh tokens;
- cookies;
- passwords;
- OAuth/OIDC secrets;
- S3/R2 credentials;
- presigned URLs;
- passport scans / documents;
- request body с ПДн.

## Проверить

1. Код.
2. Тестовые fixtures.
3. Snapshots.
4. Logs.
5. Sentry events.
6. README/docs.
7. Planning files `.ai/*`.



## Общие корпоративные правила

- Перед изменением кода составь краткий plan и список затрагиваемых файлов.
- Меняй минимальный набор файлов.
- Не добавляй production secrets, реальные `.env`, токены, ключи и пароли.
- Не логируй Authorization, cookies, access/refresh tokens, presigned URLs, пароли и ПДн.
- Не меняй публичные env/API/DB контракты без явного требования.
- Для high-risk изменений добавь rollback и verification checklist.
- Если задача затрагивает auth, DB, deployment, files, secrets или ПДн — явно запроси human review.
