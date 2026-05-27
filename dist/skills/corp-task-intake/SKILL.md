---
name: "corp-task-intake"
description: "Use at the start of any coding task to inspect project structure, detect stack, classify risk, and choose relevant corporate skills."
---

# Project intake

Используй этот skill перед любой нетривиальной задачей.

## Алгоритм

1. Определи проект: backend, frontend, fullstack, infra, docs.
2. Найди `package.json`, scripts, lockfile, Dockerfile/compose, env validation, routes, auth middleware, migrations, tests.
3. Определи корпоративный стек: Fastify, React/Ant Design, Drizzle, PostgreSQL, Keycloak, S3, Docker Compose.
4. Классифицируй риск: low / medium / high / critical.
5. Выбери релевантные skills.
6. Не пиши код до краткого change plan.



## Общие корпоративные правила

- Перед изменением кода составь краткий plan и список затрагиваемых файлов.
- Меняй минимальный набор файлов.
- Не добавляй production secrets, реальные `.env`, токены, ключи и пароли.
- Не логируй Authorization, cookies, access/refresh tokens, presigned URLs, пароли и ПДн.
- Не меняй публичные env/API/DB контракты без явного требования.
- Для high-risk изменений добавь rollback и verification checklist.
- Если задача затрагивает auth, DB, deployment, files, secrets или ПДн — явно запроси human review.
