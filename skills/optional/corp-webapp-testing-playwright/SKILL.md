---
name: "corp-webapp-testing-playwright"
description: "Use with webapp-testing/Playwright to test React portals, Keycloak login, forms, and presigned upload UI without production credentials or PII."
---

# Webapp testing / Playwright wrapper

## Правила

1. Не использовать production credentials.
2. Не тестировать на production без отдельного разрешения.
3. Screenshots/videos/traces не должны содержать ПДн.
4. Использовать staging/local test users.
5. Проверять:
   - login flow;
   - role-based UI;
   - forms;
   - presigned upload;
   - critical workflows.
6. После теста удалить временные артефакты, если они содержат чувствительные данные.



## Общие корпоративные правила

- Перед изменением кода составь краткий plan и список затрагиваемых файлов.
- Меняй минимальный набор файлов.
- Не добавляй production secrets, реальные `.env`, токены, ключи и пароли.
- Не логируй Authorization, cookies, access/refresh tokens, presigned URLs, пароли и ПДн.
- Не меняй публичные env/API/DB контракты без явного требования.
- Для high-risk изменений добавь rollback и verification checklist.
- Если задача затрагивает auth, DB, deployment, files, secrets или ПДн — явно запроси human review.
