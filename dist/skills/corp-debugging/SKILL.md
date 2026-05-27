---
name: "corp-debugging"
description: "Use for bugs and failing tests: reproduce, isolate, form hypotheses, test them, fix, and add regression coverage."
---

# Structured debugging

## Цикл

1. Reproduce: зафиксируй точную ошибку, входные данные, окружение.
2. Isolate: сузь область до компонента/endpoint/query.
3. Hypothesis: сформулируй 1–3 проверяемые гипотезы.
4. Verify: проверь гипотезы логами, тестами, минимальным запуском.
5. Fix: внеси минимальное исправление.
6. Regression: добавь тест или smoke-check.
7. Report: опиши root cause и проверку.

## Частые причины

- null/undefined;
- async timing;
- transaction boundary;
- stale cache/JWKS;
- DB connection pool;
- Date/timezone;
- type coercion;
- missing env;
- CORS/cookie/SameSite;
- wrong Keycloak issuer/audience.



## Общие корпоративные правила

- Перед изменением кода составь краткий plan и список затрагиваемых файлов.
- Меняй минимальный набор файлов.
- Не добавляй production secrets, реальные `.env`, токены, ключи и пароли.
- Не логируй Authorization, cookies, access/refresh tokens, presigned URLs, пароли и ПДн.
- Не меняй публичные env/API/DB контракты без явного требования.
- Для high-risk изменений добавь rollback и verification checklist.
- Если задача затрагивает auth, DB, deployment, files, secrets или ПДн — явно запроси human review.
