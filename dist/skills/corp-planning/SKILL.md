---
name: "corp-planning"
description: "Use for long or multi-step tasks to maintain task_plan.md, findings.md, and progress.md without leaking secrets or PII."
---

# Persistent planning

Используй для задач длиннее 10–15 минут, миграций, рефакторинга, Keycloak/DB/deploy задач.

## Рабочие файлы

Предпочтительный путь:

```text
.ai/task_plan.md
.ai/findings.md
.ai/progress.md
```

## Правила

1. Создай или обнови task_plan.md с целью, scope, рисками и rollback.
2. В findings.md записывай факты, найденные в коде.
3. В progress.md фиксируй выполненные шаги.
4. После каждых 2–3 значимых операций обновляй progress.
5. Не записывай секреты, production IP, токены, пароли, ПДн.
6. Перед commit проверь, можно ли коммитить `.ai/*`; если нет — добавь в `.gitignore`.



## Общие корпоративные правила

- Перед изменением кода составь краткий plan и список затрагиваемых файлов.
- Меняй минимальный набор файлов.
- Не добавляй production secrets, реальные `.env`, токены, ключи и пароли.
- Не логируй Authorization, cookies, access/refresh tokens, presigned URLs, пароли и ПДн.
- Не меняй публичные env/API/DB контракты без явного требования.
- Для high-risk изменений добавь rollback и verification checklist.
- Если задача затрагивает auth, DB, deployment, files, secrets или ПДн — явно запроси human review.
