# corpstandart_vc_skills

Корпоративный набор installable skills для работы в VS Code с Claude Code и Codex.

Набор учитывает корпоративный стек:

- backend: Node.js + TypeScript + Fastify;
- frontend: React + TypeScript + Ant Design 5;
- БД: Yandex Managed PostgreSQL;
- ORM/migrations: Drizzle ORM + SQL-first migrations;
- auth: Keycloak + Active Directory, подрядчики как local users Keycloak;
- файлы: S3-compatible storage через presigned URL;
- runtime: Docker Compose;
- deployment: Docker image → registry → rolling update;
- observability: Sentry SaaS, Yandex Monitoring / Managed Prometheus, Cloud Logging / Monium Logs.

---

## Что внутри

```text
dist/skills/                 # installable skills для Claude Code и Codex
skills/global/               # исходники global skills
skills/project/              # исходники project skills
skills/optional/             # optional wrappers
CLAUDE.md                    # инструкции для Claude Code
AGENTS.md                    # инструкции для Codex
scripts/install.ps1          # установка на Windows / PowerShell
scripts/install.sh           # установка на Linux/macOS
manifests/skills.manifest.json
manifests/external-skills.lock.json
SECURITY_REVIEW_EXTERNAL_SKILLS.md
third-party/THIRD_PARTY_POLICY.md
third-party/reviews/
docs/INSTALL.md
docs/SKILL_SET.md
```

---

## Как подключить к VS Code

### Вариант 1. Установка глобально на машину разработчика

Используется для дисциплины агента: планирование, debugging, TDD, worktrees, no-secrets, freshness check.

#### Windows / PowerShell

```powershell
git clone https://github.com/YOUR_ORG/corpstandart_vc_skills.git $env:USERPROFILE\.corpstandart_vc_skills

cd $env:USERPROFILE\.corpstandart_vc_skills

pwsh ./scripts/install.ps1 -Scope User -Target Both -Mode Copy
```

#### macOS / Linux

```bash
git clone https://github.com/YOUR_ORG/corpstandart_vc_skills.git ~/.corpstandart_vc_skills

cd ~/.corpstandart_vc_skills

bash ./scripts/install.sh --scope user --target both --mode copy
```

Будут установлены:

```text
Claude Code:
  ~/.claude/skills

Codex:
  ~/.agents/skills
  ~/.codex/AGENTS.md, если файла ещё нет
```

---

### Вариант 2. Установка в конкретный портал

Рекомендуется для порталов.

В корне репозитория портала:

#### Windows / PowerShell

```powershell
git submodule add https://github.com/YOUR_ORG/corpstandart_vc_skills.git .ai/corpstandart_vc_skills

pwsh ./.ai/corpstandart_vc_skills/scripts/install.ps1 -Scope Project -Target Both -Mode Copy -ProjectRoot .
```

#### macOS / Linux

```bash
git submodule add https://github.com/YOUR_ORG/corpstandart_vc_skills.git .ai/corpstandart_vc_skills

bash ./.ai/corpstandart_vc_skills/scripts/install.sh --scope project --target both --mode copy --project-root .
```

Будут созданы:

```text
.claude/skills/      # skills для Claude Code
.agents/skills/      # skills для Codex
CLAUDE.md            # инструкции Claude Code
AGENTS.md            # инструкции Codex
```

Если `CLAUDE.md` или `AGENTS.md` уже существуют, скрипт не должен перетирать их автоматически. Объедините инструкции вручную.

---

## Как использовать в Claude Code

В VS Code с Claude Code можно явно вызвать skill:

```text
/corp-task-intake
/corp-keycloak-oidc
/corp-db-drizzle-postgres
/corp-deploy-compose
/corp-security-review
```

Пример запроса:

```text
Используй corp-task-intake, corp-keycloak-oidc, corp-user-identity-linking и corp-security-review.
Нужно подключить портал к Keycloak, но сохранить локальные роли пользователей.
Сначала покажи план и список файлов.
```

---

## Как использовать в Codex

В VS Code с Codex можно явно вызвать skill:

```text
$corp-task-intake
$corp-keycloak-oidc
$corp-db-drizzle-postgres
$corp-deploy-compose
$corp-security-review
```

Пример запроса:

```text
Используй $corp-task-intake, $corp-db-drizzle-postgres и $corp-testing.
Нужно добавить SQL-first migration и тесты, не меняя старые миграции.
```

---

## Какие skills за что отвечают

### Global skills

| Skill | Назначение |
|---|---|
| `corp-task-intake` | Старт задачи: изучить проект, определить стек, риск, выбрать skills |
| `corp-planning` | Длинные задачи: `.ai/task_plan.md`, `.ai/findings.md`, `.ai/progress.md` |
| `corp-tdd` | TDD/red-green-refactor |
| `corp-debugging` | Debugging cycle: reproduce → isolate → hypothesis → fix |
| `corp-safe-refactor` | Безопасный refactor без изменения поведения |
| `corp-git-worktree` | Git worktree isolation для параллельных задач |
| `corp-freshness-check` | Проверка версий, changelog, breaking changes, advisories |
| `corp-no-secrets` | Запрет секретов, ПДн, токенов, presigned URLs |

### Project skills

| Skill | Назначение |
|---|---|
| `corp-backend-fastify` | Fastify backend routes, validation, auth guards, logging |
| `corp-frontend-react-antd` | React/AntD frontend patterns |
| `corp-keycloak-oidc` | Подключение портала к Keycloak/OIDC |
| `corp-user-identity-linking` | Сохранение ролей через `keycloak_sub → local_user_id` |
| `corp-db-drizzle-postgres` | Drizzle + SQL-first migrations + PostgreSQL |
| `corp-postgres-zero-downtime` | Expand/contract migrations, concurrent indexes, backfills |
| `corp-jobs-outbox` | PostgreSQL jobs + transactional outbox |
| `corp-files-presigned-s3` | S3/R2/cloud.ru через presigned URL |
| `corp-email-ses-postbox` | Amazon SES / Yandex Postbox transactional email |
| `corp-observability` | Sentry, metrics, logs, alerts, uptime |
| `corp-testing` | Unit/integration/auth/migration/e2e/smoke tests |
| `corp-deploy-compose` | Docker Compose deployment, migrations once, rolling update |
| `corp-no-neighbor-damage` | Деплой одного портала не трогает соседние |
| `corp-security-review` | Security review high-risk изменений |
| `corp-pr-review` | PR review, особенно AI-generated code |
| `corp-docs-runbooks` | README, runbooks, env docs, rollback docs |

### Optional wrappers

| Skill | Назначение |
|---|---|
| `corp-fastify-node-ts-expert` | Wrapper для Fastify/Node/TypeScript external expertise |
| `corp-webapp-testing-playwright` | Wrapper для webapp-testing / Playwright |
| `corp-revamp-migrations` | Большие миграции: Express→Fastify, CRA→Vite, JS→TS |
| `corp-third-party-skill-review` | Проверка внешних skills перед установкой |

---

## Внешние skills

Внешние skills не включены как код в этот архив. Они подключаются только после review и pin commit.

Проверенные направления:

- planning-with-files;
- claude-agentic-framework core-engineering;
- using-git-worktrees;
- mcollina/skills fastify/node/typescript;
- agent-revamp-skills;
- webapp-testing.

См. `SECURITY_REVIEW_EXTERNAL_SKILLS.md`.

---

## Правила безопасности

- Не устанавливать внешние skills без review.
- Не использовать production credentials в тестах.
- Не коммитить `.env`, tokens, cookies, presigned URLs.
- Не логировать ПДн.
- Не отключать local auth при миграции на Keycloak без feature flags и rollback.
- Не удалять локальные роли пользователей при SSO migration.
- Не запускать destructive Docker-команды.
- Не использовать `drizzle-kit push` в production.
- Не обновлять dependencies без `corp-freshness-check`.


---

## Вендоринг внешних skills

Архив содержит корпоративные wrappers и review policy. Внешний код скачивается только по зафиксированным commit SHA.

1. Заполнить `pinned_commit` в `manifests/external-skills.lock.json`.
2. Запустить:

```bash
python scripts/vendor_external_skills.py
```

3. Проверить `vendor/external/*/SECURITY_REVIEW.md`.
4. После ручного review решить, копировать ли внешний skill в `dist/skills`.

Не скачивайте внешний код по `main/master` без pin commit.

---

## Финальная сборка с внешними skills

В этот архив включены vetted snapshots из загруженных zip:

- `planning-with-files` — полный skill с tools/scripts/templates;
- `webapp-testing` и `skill-creator` из `anthropics/skills`;
- `fastify`, `node`, `typescript-magician` из `mcollina/skills`;
- полный `claude-agentic-framework` в `vendor/external`, но активный `dist/skills` содержит только selected skills с префиксом `agentic-`;
- `Sequelize Migration Expert` исключён.

Подробности см. в:

```text
SECURITY_REVIEW_INCLUDED_EXTERNAL_SKILLS.md
manifests/external-skills.lock.json
vendor/external/*/SECURITY_REVIEW.md
```

### Дополнительные внешние skills в dist

```text
planning-with-files
webapp-testing
skill-creator
fastify-best-practices
node
typescript-magician
agentic-debugging
agentic-test-driven-development
agentic-refactoring-code
agentic-data-management
agentic-dependency-management
agentic-implementing-code
agentic-optimizing-code
agentic-testing
agentic-data-to-ui
agentic-security-review
agentic-threat-modeling
agentic-application-security
agentic-identity-access
agentic-context-management
agentic-decomposing-tasks
agentic-documentation
agentic-designing-apis
agentic-writing-adrs
agentic-observability
agentic-incident-management
```

### Важное правило

External skills не отменяют корпоративные. Если external skill конфликтует с `corp-*`, приоритет у `corp-*`.
