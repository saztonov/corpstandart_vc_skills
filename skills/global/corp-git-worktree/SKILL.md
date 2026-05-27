---
name: "corp-git-worktree"
description: "Use for parallel tasks across portals or long migrations: create isolated git worktrees, avoid branch switching conflicts, and keep work scoped."
---

# Git worktree isolation

## Когда использовать

- параллельные задачи по нескольким порталам;
- долгий refactor;
- миграция Keycloak;
- проверка альтернативной стратегии;
- hotfix рядом с незавершённой feature.

## Правила

1. Один worktree = одна задача.
2. Имя: `../worktrees/<repo>-<task-id>`.
3. Перед стартом: `git status`.
4. Не копируй production `.env`.
5. Не запускай destructive scripts из случайного worktree.
6. Перед удалением worktree проверь незакоммиченные изменения.



## Общие корпоративные правила

- Перед изменением кода составь краткий plan и список затрагиваемых файлов.
- Меняй минимальный набор файлов.
- Не добавляй production secrets, реальные `.env`, токены, ключи и пароли.
- Не логируй Authorization, cookies, access/refresh tokens, presigned URLs, пароли и ПДн.
- Не меняй публичные env/API/DB контракты без явного требования.
- Для high-risk изменений добавь rollback и verification checklist.
- Если задача затрагивает auth, DB, deployment, files, secrets или ПДн — явно запроси human review.
