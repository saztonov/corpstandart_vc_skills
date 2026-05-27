---
name: "corp-docs-runbooks"
description: "Use when changing behavior, env, deployment, auth, DB, files, email, or observability: update README, runbooks, env docs, API docs, and rollback notes."
---

# Docs and runbooks

## Обновить при изменении

- env variables;
- auth flow;
- DB migrations;
- deployment;
- email;
- files/S3;
- monitoring/logging/Sentry;
- external integrations.

## Минимум

1. Что изменилось.
2. Как настроить.
3. Как проверить.
4. Как откатить.
5. Типовые ошибки.



## Общие корпоративные правила

- Перед изменением кода составь краткий plan и список затрагиваемых файлов.
- Меняй минимальный набор файлов.
- Не добавляй production secrets, реальные `.env`, токены, ключи и пароли.
- Не логируй Authorization, cookies, access/refresh tokens, presigned URLs, пароли и ПДн.
- Не меняй публичные env/API/DB контракты без явного требования.
- Для high-risk изменений добавь rollback и verification checklist.
- Если задача затрагивает auth, DB, deployment, files, secrets или ПДн — явно запроси human review.
