---
name: "corp-testing"
description: "Use to choose and write the right tests: unit, integration, auth, migration, contract, Playwright E2E, smoke, and regression checks."
---

# Testing standard

## Выбрать уровень

- Unit: pure logic.
- Integration: API + DB + external mocks.
- Auth: Keycloak JWT, roles, disabled users.
- Migration: SQL migrations and rollback notes.
- Contract: frontend/backend API compatibility.
- E2E: Playwright for critical user flows.
- Smoke: post-deploy health.

## Правила

1. Тест должен проверять поведение.
2. Не создавать fake tests.
3. Для bugfix добавить regression test.
4. Для auth/db/deploy изменений нужны integration/smoke checks.



## Общие корпоративные правила

- Перед изменением кода составь краткий plan и список затрагиваемых файлов.
- Меняй минимальный набор файлов.
- Не добавляй production secrets, реальные `.env`, токены, ключи и пароли.
- Не логируй Authorization, cookies, access/refresh tokens, presigned URLs, пароли и ПДн.
- Не меняй публичные env/API/DB контракты без явного требования.
- Для high-risk изменений добавь rollback и verification checklist.
- Если задача затрагивает auth, DB, deployment, files, secrets или ПДн — явно запроси human review.
