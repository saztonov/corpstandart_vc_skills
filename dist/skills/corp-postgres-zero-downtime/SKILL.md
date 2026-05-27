---
name: "corp-postgres-zero-downtime"
description: "Use for production PostgreSQL schema changes requiring rolling-deploy compatibility, concurrent indexes, batch backfills, or destructive changes."
---

# PostgreSQL zero-downtime migrations

## Использовать при

- rename/drop column;
- change nullable/required;
- change enum/type;
- large table index;
- data backfill;
- JSONB/GIN indexes.

## Expand/contract

1. Expand: добавить новую совместимую схему.
2. Deploy code, который умеет читать/писать обе схемы.
3. Backfill batch-ами.
4. Switch reads.
5. Contract: удалить старое отдельным релизом.

## Indexes

- Для больших таблиц использовать `CREATE INDEX CONCURRENTLY`.
- Не запускать concurrent index внутри transaction.
- Проверять invalid indexes.
- Использовать `lock_timeout` / `statement_timeout` по ситуации.



## Общие корпоративные правила

- Перед изменением кода составь краткий plan и список затрагиваемых файлов.
- Меняй минимальный набор файлов.
- Не добавляй production secrets, реальные `.env`, токены, ключи и пароли.
- Не логируй Authorization, cookies, access/refresh tokens, presigned URLs, пароли и ПДн.
- Не меняй публичные env/API/DB контракты без явного требования.
- Для high-risk изменений добавь rollback и verification checklist.
- Если задача затрагивает auth, DB, deployment, files, secrets или ПДн — явно запроси human review.
