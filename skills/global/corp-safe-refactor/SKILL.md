---
name: "corp-safe-refactor"
description: "Use for refactoring without behavior changes: preserve public API, add equivalence checks, keep diff scoped, and avoid unrelated rewrites."
---

# Safe refactoring

## Правила

1. Не меняй поведение без отдельного требования.
2. До изменения зафиксируй current behavior тестами или snapshots.
3. Не меняй public API/env/DB schema без explicit approval.
4. Разделяй refactor и feature в разные PR.
5. Если refactor большой — используй git worktree и planning.
6. После refactor запусти regression checks.



## Общие корпоративные правила

- Перед изменением кода составь краткий plan и список затрагиваемых файлов.
- Меняй минимальный набор файлов.
- Не добавляй production secrets, реальные `.env`, токены, ключи и пароли.
- Не логируй Authorization, cookies, access/refresh tokens, presigned URLs, пароли и ПДн.
- Не меняй публичные env/API/DB контракты без явного требования.
- Для high-risk изменений добавь rollback и verification checklist.
- Если задача затрагивает auth, DB, deployment, files, secrets или ПДн — явно запроси human review.
