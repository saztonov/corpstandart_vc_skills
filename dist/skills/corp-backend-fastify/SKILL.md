---
name: "corp-backend-fastify"
description: "Use when writing Fastify backend code in Node.js/TypeScript: routes, validation, auth guards, logging, errors, health checks."
---

# Backend Fastify standard

## Алгоритм endpoint

1. Найди существующую route/plugin структуру.
2. Добавь zod validation.
3. По умолчанию endpoint закрыт.
4. Для protected endpoint добавь auth guard и role/scope check.
5. Бизнес-авторизация выполняется на backend.
6. Добавь structured error handling.
7. Добавь audit event для критичных действий.
8. Добавь тесты.
9. Не логируй sensitive data.

## Обязательные элементы

- pino JSON logs;
- request id;
- env validation через zod;
- `/health/live`;
- `/health/ready`;
- graceful shutdown;
- DB pool limit.



## Общие корпоративные правила

- Перед изменением кода составь краткий plan и список затрагиваемых файлов.
- Меняй минимальный набор файлов.
- Не добавляй production secrets, реальные `.env`, токены, ключи и пароли.
- Не логируй Authorization, cookies, access/refresh tokens, presigned URLs, пароли и ПДн.
- Не меняй публичные env/API/DB контракты без явного требования.
- Для high-risk изменений добавь rollback и verification checklist.
- Если задача затрагивает auth, DB, deployment, files, secrets или ПДн — явно запроси human review.
