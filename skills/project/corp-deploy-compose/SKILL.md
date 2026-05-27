---
name: "corp-deploy-compose"
description: "Use for Docker Compose production deployment: build image, push to registry, apply migrations once, rolling update VM by VM, health gates, and report."
disable-model-invocation: true
---

# Deployment with Docker Compose

## Flow

1. Deploy lock.
2. Preflight checks.
3. Build Docker image from exact commit.
4. Push immutable tag to registry.
5. Migration plan.
6. Apply SQL migrations once.
7. Update backend-vm-1.
8. Health check.
9. Update backend-vm-2.
10. Health check.
11. Update workers.
12. Deploy report.

## Запрещено

- `git pull` на production VM;
- `npm install` на production VM;
- `npm run build` на production VM;
- глобальный `docker system prune`;
- `docker stop $(docker ps -q)`.



## Общие корпоративные правила

- Перед изменением кода составь краткий plan и список затрагиваемых файлов.
- Меняй минимальный набор файлов.
- Не добавляй production secrets, реальные `.env`, токены, ключи и пароли.
- Не логируй Authorization, cookies, access/refresh tokens, presigned URLs, пароли и ПДн.
- Не меняй публичные env/API/DB контракты без явного требования.
- Для high-risk изменений добавь rollback и verification checklist.
- Если задача затрагивает auth, DB, deployment, files, secrets или ПДн — явно запроси human review.
