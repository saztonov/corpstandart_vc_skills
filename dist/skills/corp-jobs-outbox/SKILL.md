---
name: "corp-jobs-outbox"
description: "Use for PostgreSQL-based jobs and transactional outbox with retries, locks, idempotency, and multi-VM workers."
---

# PostgreSQL jobs / outbox

## Job record

- id;
- type;
- payload;
- status;
- attempts;
- max_attempts;
- next_run_at;
- locked_by;
- locked_until;
- last_error;
- created_at;
- updated_at.

## Правила

1. Business change и outbox event создаются в одной DB transaction.
2. Worker может запускаться на нескольких VM.
3. Захват задачи атомарный.
4. Lock имеет TTL.
5. Retry с exponential backoff + jitter.
6. Dead state для ручного анализа.
7. Каждая задача идемпотентна.



## Общие корпоративные правила

- Перед изменением кода составь краткий plan и список затрагиваемых файлов.
- Меняй минимальный набор файлов.
- Не добавляй production secrets, реальные `.env`, токены, ключи и пароли.
- Не логируй Authorization, cookies, access/refresh tokens, presigned URLs, пароли и ПДн.
- Не меняй публичные env/API/DB контракты без явного требования.
- Для high-risk изменений добавь rollback и verification checklist.
- Если задача затрагивает auth, DB, deployment, files, secrets или ПДн — явно запроси human review.
