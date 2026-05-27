---
name: "corp-user-identity-linking"
description: "Use when linking Keycloak identities to existing portal users so local roles and object permissions are preserved."
---

# User identity linking

## Цель

Сохранить существующие роли/доступы портала при переходе на Keycloak.

## Таблица

```sql
CREATE TABLE user_identities (
  id uuid primary key,
  local_user_id uuid not null references users(id),
  provider text not null,
  keycloak_sub text not null,
  external_email text,
  external_username text,
  linked_at timestamptz not null default now(),
  unique(provider, keycloak_sub)
);
```

## Auto-link правила

1. Если `keycloak_sub` уже привязан — использовать local_user_id.
2. Если нет — искать approved migration key.
3. Если найден ровно один local user — связать.
4. Если найдено несколько — блокировать и создать conflict.
5. Если local user disabled — не логинить.
6. Если employee/contractor mismatch — не логинить.
7. Роли и бизнес-доступы остаются в БД портала.



## Общие корпоративные правила

- Перед изменением кода составь краткий plan и список затрагиваемых файлов.
- Меняй минимальный набор файлов.
- Не добавляй production secrets, реальные `.env`, токены, ключи и пароли.
- Не логируй Authorization, cookies, access/refresh tokens, presigned URLs, пароли и ПДн.
- Не меняй публичные env/API/DB контракты без явного требования.
- Для high-risk изменений добавь rollback и verification checklist.
- Если задача затрагивает auth, DB, deployment, files, secrets или ПДн — явно запроси human review.
