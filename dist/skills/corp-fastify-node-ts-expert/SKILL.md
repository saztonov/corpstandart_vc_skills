---
name: "corp-fastify-node-ts-expert"
description: "Use as a wrapper for external Fastify/Node/TypeScript expert skills; corporate standards override external advice."
---

# Fastify / Node / TypeScript expert wrapper

Использовать вместе с проверенными external skills, например Fastify/Node/TypeScript expertise.

## Приоритет

Если external skill конфликтует с корпоративным стандартом, выполняй корпоративный стандарт.

## Обязательные корпоративные правила

- Fastify routes закрыты по умолчанию.
- zod validation.
- pino JSON logs.
- Keycloak JWT / локальный auth guard.
- Drizzle SQL-first migrations.
- No secrets/PII in logs.
- Tests или verification checklist.



## Общие корпоративные правила

- Перед изменением кода составь краткий plan и список затрагиваемых файлов.
- Меняй минимальный набор файлов.
- Не добавляй production secrets, реальные `.env`, токены, ключи и пароли.
- Не логируй Authorization, cookies, access/refresh tokens, presigned URLs, пароли и ПДн.
- Не меняй публичные env/API/DB контракты без явного требования.
- Для high-risk изменений добавь rollback и verification checklist.
- Если задача затрагивает auth, DB, deployment, files, secrets или ПДн — явно запроси human review.
