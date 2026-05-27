---
name: "corp-keycloak-oidc"
description: "Use when integrating a portal with Keycloak/OIDC: redirect login, callback, JWT verification, roles, feature flags, and rollback."
disable-model-invocation: false
---

# Keycloak / OIDC integration

## Цель

Перевести портал на SSO без потери локальных ролей.

## Алгоритм

1. Добавь OIDC config: issuer, client_id, redirect_uri, client_secret если backend flow.
2. Добавь SSO login и callback.
3. Backend проверяет JWT через JWKS:
   - signature;
   - issuer;
   - audience;
   - expiration.
4. Добавь feature flags:
   - `SSO_ENABLED`;
   - `LOCAL_LOGIN_ENABLED`;
   - `KEYCLOAK_REQUIRED_FOR_EMPLOYEES`.
5. Не отключай старый login сразу.
6. Не удаляй локальных пользователей и роли.
7. Добавь audit events.
8. Добавь rollback.



## Общие корпоративные правила

- Перед изменением кода составь краткий plan и список затрагиваемых файлов.
- Меняй минимальный набор файлов.
- Не добавляй production secrets, реальные `.env`, токены, ключи и пароли.
- Не логируй Authorization, cookies, access/refresh tokens, presigned URLs, пароли и ПДн.
- Не меняй публичные env/API/DB контракты без явного требования.
- Для high-risk изменений добавь rollback и verification checklist.
- Если задача затрагивает auth, DB, deployment, files, secrets или ПДн — явно запроси human review.
