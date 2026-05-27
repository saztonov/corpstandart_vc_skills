---
name: "corp-observability"
description: "Use for logs, metrics, Sentry, uptime, dashboards, and alerts using managed/SaaS-first observability."
---

# Observability standard

## Используем

- Sentry SaaS;
- Yandex Monitoring;
- Yandex Managed Service for Prometheus;
- Yandex Cloud Logging / Monium Logs;
- Node Exporter;
- cAdvisor при необходимости;
- Uptime Kuma или uptime-SaaS.

## Логи

- pino JSON;
- request_id;
- portal/service/env/version;
- redaction.

## Sentry

- `sendDefaultPii=false`;
- `beforeSend` redaction;
- source maps для frontend;
- не отправлять request body, cookies, tokens, presigned URLs.

## Метрики

- request rate;
- 5xx;
- p95/p99;
- DB pool;
- queue/dead jobs;
- Keycloak/AD errors.



## Общие корпоративные правила

- Перед изменением кода составь краткий plan и список затрагиваемых файлов.
- Меняй минимальный набор файлов.
- Не добавляй production secrets, реальные `.env`, токены, ключи и пароли.
- Не логируй Authorization, cookies, access/refresh tokens, presigned URLs, пароли и ПДн.
- Не меняй публичные env/API/DB контракты без явного требования.
- Для high-risk изменений добавь rollback и verification checklist.
- Если задача затрагивает auth, DB, deployment, files, secrets или ПДн — явно запроси human review.
