---
name: "corp-email-ses-postbox"
description: "Use for transactional email: Amazon SES as primary provider, Yandex Postbox as allowed alternative, templates, audit, bounce/complaint handling."
---

# Transactional email

## Provider

- Основной: Amazon SES.
- Допустимый альтернативный: Yandex Postbox.

## Требования

1. SPF/DKIM/DMARC.
2. Bounce/complaint handling.
3. Suppression list.
4. Отправка через `@su10/mail`.
5. Security emails аудируются.
6. Rate-limit.
7. Secrets только в secret storage.
8. Не логировать body с ПДн.



## Общие корпоративные правила

- Перед изменением кода составь краткий plan и список затрагиваемых файлов.
- Меняй минимальный набор файлов.
- Не добавляй production secrets, реальные `.env`, токены, ключи и пароли.
- Не логируй Authorization, cookies, access/refresh tokens, presigned URLs, пароли и ПДн.
- Не меняй публичные env/API/DB контракты без явного требования.
- Для high-risk изменений добавь rollback и verification checklist.
- Если задача затрагивает auth, DB, deployment, files, secrets или ПДн — явно запроси human review.
