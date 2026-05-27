---
name: "corp-db-drizzle-postgres"
description: "Use for Yandex Managed PostgreSQL + Drizzle SQL-first migrations: safe migrations, schema sync, connection budget, and query review."
---

# PostgreSQL / Drizzle standard

## Правила

1. Production schema changes только через versioned SQL migrations.
2. `drizzle-kit push` не используется в production.
3. Старые migrations не изменяются.
4. Миграции запускаются отдельным deployment step.
5. Backend/worker не запускают миграции при старте.
6. Drizzle TS schema должна соответствовать фактической SQL schema.
7. Перед новым DB user рассчитать conn_limit.
8. Перед новым pool.max проверить общий connection budget.



## Общие корпоративные правила

- Перед изменением кода составь краткий plan и список затрагиваемых файлов.
- Меняй минимальный набор файлов.
- Не добавляй production secrets, реальные `.env`, токены, ключи и пароли.
- Не логируй Authorization, cookies, access/refresh tokens, presigned URLs, пароли и ПДн.
- Не меняй публичные env/API/DB контракты без явного требования.
- Для high-risk изменений добавь rollback и verification checklist.
- Если задача затрагивает auth, DB, deployment, files, secrets или ПДн — явно запроси human review.
