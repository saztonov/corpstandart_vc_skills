---
name: "corp-tdd"
description: "Use when implementing business logic, auth, DB, jobs, or bugfixes: write a failing test first when practical, then implement minimal code."
---

# Test-driven development

Используй для новой логики, auth, role checks, jobs, migrations, bugfixes.

## Алгоритм

1. Сформулируй ожидаемое поведение.
2. Добавь failing test или regression test.
3. Убедись, что тест действительно падает по ожидаемой причине.
4. Реализуй минимальный код.
5. Запусти тест.
6. Сделай небольшой refactor без изменения поведения.
7. Если тест невозможен — объясни почему и дай ручной verification checklist.



## Общие корпоративные правила

- Перед изменением кода составь краткий plan и список затрагиваемых файлов.
- Меняй минимальный набор файлов.
- Не добавляй production secrets, реальные `.env`, токены, ключи и пароли.
- Не логируй Authorization, cookies, access/refresh tokens, presigned URLs, пароли и ПДн.
- Не меняй публичные env/API/DB контракты без явного требования.
- Для high-risk изменений добавь rollback и verification checklist.
- Если задача затрагивает auth, DB, deployment, files, secrets или ПДн — явно запроси human review.
