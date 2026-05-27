---
name: "corp-third-party-skill-review"
description: "Use before adopting any external skill from GitHub or marketplaces: audit source, scripts, hooks, network access, license, pin commit, and define allowed scope."
---

# Third-party skill review

## Проверить

1. Source repository and owner.
2. License.
3. Pinned commit/tag.
4. Last update and maintenance.
5. `SKILL.md` instructions.
6. scripts/hooks/MCP/network access.
7. Shell commands.
8. Attempts to access `.env`, SSH keys, tokens.
9. Instructions that override user/system constraints.
10. Allowed install scope: global/project/optional.

## Решение

- approved;
- approved with wrapper;
- quarantine;
- rejected.

## Запись

Добавить запись в `manifests/external-skills.lock.json`.



## Общие корпоративные правила

- Перед изменением кода составь краткий plan и список затрагиваемых файлов.
- Меняй минимальный набор файлов.
- Не добавляй production secrets, реальные `.env`, токены, ключи и пароли.
- Не логируй Authorization, cookies, access/refresh tokens, presigned URLs, пароли и ПДн.
- Не меняй публичные env/API/DB контракты без явного требования.
- Для high-risk изменений добавь rollback и verification checklist.
- Если задача затрагивает auth, DB, deployment, files, secrets или ПДн — явно запроси human review.
