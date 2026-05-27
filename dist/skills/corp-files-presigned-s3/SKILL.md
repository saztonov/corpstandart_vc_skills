---
name: "corp-files-presigned-s3"
description: "Use for S3-compatible file upload/download: upload sessions, presigned URLs, object keys, file records, processing jobs, and soft delete."
---

# S3-compatible files via presigned URLs

## Production upload flow

1. Backend создаёт upload session.
2. Backend генерирует object key.
3. Backend выдаёт presigned URL.
4. Frontend загружает файл напрямую в S3/R2/cloud.ru.
5. Frontend подтверждает загрузку.
6. Backend проверяет объект.
7. Backend создаёт file record.
8. Backend создаёт jobs обработки.

## Запрещено

- backend-upload как production-путь;
- object key из пользовательского ввода;
- ПДн в object key;
- логирование presigned URL;
- считать файл принятым до проверки объекта.



## Общие корпоративные правила

- Перед изменением кода составь краткий plan и список затрагиваемых файлов.
- Меняй минимальный набор файлов.
- Не добавляй production secrets, реальные `.env`, токены, ключи и пароли.
- Не логируй Authorization, cookies, access/refresh tokens, presigned URLs, пароли и ПДн.
- Не меняй публичные env/API/DB контракты без явного требования.
- Для high-risk изменений добавь rollback и verification checklist.
- Если задача затрагивает auth, DB, deployment, files, secrets или ПДн — явно запроси human review.
