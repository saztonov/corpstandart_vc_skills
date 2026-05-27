---
name: "corp-frontend-react-antd"
description: "Use when writing React + TypeScript + Ant Design frontend code: pages, forms, API calls, route guards, Sentry, and presigned upload UI."
---

# Frontend React / Ant Design standard

## Правила

1. Используй существующие patterns проекта.
2. Не храни секреты во frontend.
3. Role checks во frontend только для UX.
4. Финальная авторизация — только backend.
5. Добавляй loading/error/empty states.
6. Для форм используй явную validation.
7. Для файлов используй presigned upload flow.
8. Не отправляй файлы через backend API.
9. Sentry frontend должен scrub'ить PII.



## Общие корпоративные правила

- Перед изменением кода составь краткий plan и список затрагиваемых файлов.
- Меняй минимальный набор файлов.
- Не добавляй production secrets, реальные `.env`, токены, ключи и пароли.
- Не логируй Authorization, cookies, access/refresh tokens, presigned URLs, пароли и ПДн.
- Не меняй публичные env/API/DB контракты без явного требования.
- Для high-risk изменений добавь rollback и verification checklist.
- Если задача затрагивает auth, DB, deployment, files, secrets или ПДн — явно запроси human review.
