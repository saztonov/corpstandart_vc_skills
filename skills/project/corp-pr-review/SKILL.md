---
name: "corp-pr-review"
description: "Use before merging PRs, especially AI-generated changes: scope, tests, migrations, security, docs, rollback, and fake-test detection."
---

# PR review

## Checklist

1. Scope соответствует задаче.
2. Нет unrelated refactor.
3. Тесты проверяют поведение.
4. Нет fake tests.
5. Миграции безопасны.
6. Auth/roles не ослаблены.
7. Logs/Sentry не получают secrets/PII.
8. Docs/env/runbook обновлены.
9. Rollback описан.
10. Verification checklist выполним.



## Общие корпоративные правила

- Перед изменением кода составь краткий plan и список затрагиваемых файлов.
- Меняй минимальный набор файлов.
- Не добавляй production secrets, реальные `.env`, токены, ключи и пароли.
- Не логируй Authorization, cookies, access/refresh tokens, presigned URLs, пароли и ПДн.
- Не меняй публичные env/API/DB контракты без явного требования.
- Для high-risk изменений добавь rollback и verification checklist.
- Если задача затрагивает auth, DB, deployment, files, secrets или ПДн — явно запроси human review.
