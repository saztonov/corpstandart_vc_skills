---
name: "corp-revamp-migrations"
description: "Use for large migrations such as Express→Fastify, CRA→Vite, JS→TS, or auth migration: audit, strategy, behavioral equivalence, staged rollout."
---

# Revamp / migration strategy

## Фазы

1. Codebase audit.
2. Migration strategy: parallel run / strangler / staged rollout.
3. Behavioral equivalence tests.
4. Implementation in small slices.
5. Staging verification.
6. Production rollout with rollback triggers.
7. Stabilization.

## Требования

- planning files;
- git worktree;
- tests before migration;
- feature flags;
- no big bang without approval;
- rollback notes.



## Общие корпоративные правила

- Перед изменением кода составь краткий plan и список затрагиваемых файлов.
- Меняй минимальный набор файлов.
- Не добавляй production secrets, реальные `.env`, токены, ключи и пароли.
- Не логируй Authorization, cookies, access/refresh tokens, presigned URLs, пароли и ПДн.
- Не меняй публичные env/API/DB контракты без явного требования.
- Для high-risk изменений добавь rollback и verification checklist.
- Если задача затрагивает auth, DB, deployment, files, secrets или ПДн — явно запроси human review.
