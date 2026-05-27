---
name: "corp-no-neighbor-damage"
description: "Use when changing deployment/runtime on shared VM: ensure a portal deploy cannot affect neighboring portals or Keycloak."
---

# No neighbor damage

## Правила

1. Один портал = один compose project.
2. Keycloak = отдельный infra compose project.
3. Работать только в `/opt/portals/<portal>`.
4. Не трогать `/opt/infra/keycloak` при деплое портала.
5. Не выполнять глобальные docker-команды.
6. Проверять labels контейнеров.
7. Deploy report должен перечислить изменённые контейнеры.
8. Если изменение затрагивает ALB/nginx/shared network — нужен отдельный review.



## Общие корпоративные правила

- Перед изменением кода составь краткий plan и список затрагиваемых файлов.
- Меняй минимальный набор файлов.
- Не добавляй production secrets, реальные `.env`, токены, ключи и пароли.
- Не логируй Authorization, cookies, access/refresh tokens, presigned URLs, пароли и ПДн.
- Не меняй публичные env/API/DB контракты без явного требования.
- Для high-risk изменений добавь rollback и verification checklist.
- Если задача затрагивает auth, DB, deployment, files, secrets или ПДн — явно запроси human review.
