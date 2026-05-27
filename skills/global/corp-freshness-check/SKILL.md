---
name: "corp-freshness-check"
description: "Use before adding or upgrading dependencies, runtimes, SDKs, or managed services; verify official docs, changelog, security advisories, and compatibility."
---

# Version freshness check

## Обязательная проверка

Используй при:

- добавлении новой библиотеки;
- обновлении версии;
- изменении Node.js/Fastify/React/Ant Design/Drizzle/Keycloak/Sentry/Yandex SDK;
- добавлении managed service;
- изменении внешнего API.

## Проверить

1. Official docs.
2. Package registry.
3. GitHub releases/changelog.
4. Breaking changes.
5. Security advisories.
6. Node.js compatibility.
7. License.
8. Maintenance status.

## В PR указать

- текущая версия;
- новая версия;
- причина;
- breaking changes;
- тесты;
- rollback.



## Общие корпоративные правила

- Перед изменением кода составь краткий plan и список затрагиваемых файлов.
- Меняй минимальный набор файлов.
- Не добавляй production secrets, реальные `.env`, токены, ключи и пароли.
- Не логируй Authorization, cookies, access/refresh tokens, presigned URLs, пароли и ПДн.
- Не меняй публичные env/API/DB контракты без явного требования.
- Для high-risk изменений добавь rollback и verification checklist.
- Если задача затрагивает auth, DB, deployment, files, secrets или ПДн — явно запроси human review.
