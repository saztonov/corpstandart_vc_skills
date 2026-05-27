---
name: "corp-security-review"
description: "Use for high-risk changes: auth, DB, files, email, secrets, deployment, PII, external integrations, or AI-generated code."
---

# Security review

## Проверить

1. Нет secrets в коде, tests, snapshots, docs.
2. Нет ПДн в logs/Sentry/metrics.
3. Нет public endpoint без auth.
4. CORS не wildcard для authenticated API.
5. CSRF защищает cookie state-changing endpoints.
6. File object keys не содержат user input/PII.
7. Role checks выполняются на backend.
8. Migrations не теряют данные без review.
9. External skills/deps проверены.



## Общие корпоративные правила

- Перед изменением кода составь краткий plan и список затрагиваемых файлов.
- Меняй минимальный набор файлов.
- Не добавляй production secrets, реальные `.env`, токены, ключи и пароли.
- Не логируй Authorization, cookies, access/refresh tokens, presigned URLs, пароли и ПДн.
- Не меняй публичные env/API/DB контракты без явного требования.
- Для high-risk изменений добавь rollback и verification checklist.
- Если задача затрагивает auth, DB, deployment, files, secrets или ПДн — явно запроси human review.
