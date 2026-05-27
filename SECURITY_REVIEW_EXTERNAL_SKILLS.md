# Security review внешних skills

Дата ревью: 2026-05-27

## Резюме

Внешние skills полезны, но должны рассматриваться как supply-chain артефакты. Они могут содержать инструкции, scripts, hooks, commands, file-write patterns и скрытые assumptions, влияющие на поведение агента.

В этот архив НЕ включён непроверенный внешний код из GitHub/marketplace. Вместо этого включены:

- корпоративные installable skills;
- wrappers для внешних skills;
- security review по каждому предложенному skill;
- `manifests/external-skills.lock.json`;
- policy для принятия внешних skills;
- install scripts для корпоративных skills.

## Решение по внешним skills

| Skill | Решение | Статус |
|---|---|---|
| planning-with-files | Разрешить после review/pin; использовать через wrapper `corp-planning` | approved-with-wrapper |
| claude-agentic-framework core-engineering | Разрешить частично: TDD/debugging/refactoring/data-management; не ставить весь framework без review hooks/scripts | partial-approved |
| using-git-worktrees | Разрешить после review/pin; использовать через wrapper `corp-git-worktree` | approved-with-wrapper |
| mcollina/skills fastify/node/typescript | Разрешить после review/pin; использовать через wrapper `corp-fastify-node-ts-expert` | approved-with-wrapper |
| agent-revamp-skills | Разрешить как optional migration pack после review; использовать через wrapper `corp-revamp-migrations` | optional-reviewed |
| Sequelize Migration Expert | Не подключать напрямую: стек использует Drizzle/SQL-first. Перенести PostgreSQL-паттерны в `corp-postgres-zero-downtime` | do-not-install |
| webapp-testing | Разрешить после review/pin; использовать через wrapper `corp-webapp-testing-playwright` | approved-with-wrapper |

---

## 1. planning-with-files

### Польза

- Удерживает цель на длинных задачах.
- Поддерживает persistent planning через файлы.
- Полезен для Keycloak migration, DB migrations, refactor, deployment changes.

### Риски

- Файлы планирования могут попасть в git.
- В planning files могут случайно попасть секреты, production IP, ПДн, токены.
- Hooks, если используются, могут писать файлы автоматически.
- Частые обновления файлов могут шуметь в diff.

### Корпоративные условия использования

- Использовать путь `.ai/task_plan.md`, `.ai/findings.md`, `.ai/progress.md`.
- Не писать секреты и ПДн.
- Добавить `.ai/` в `.gitignore`, если команда не коммитит planning.
- Перед commit проверять содержимое `.ai/*`.
- Включать на длинных задачах, не обязательно на маленьких правках.

### Рекомендуемая интеграция

- Global install после pin commit.
- Corporate wrapper: `corp-planning`.

---

## 2. claude-agentic-framework core-engineering

### Польза

- TDD discipline.
- Structured debugging.
- Safe refactoring.
- Data-management patterns.
- Может повысить качество AI-generated code.

### Риски

- Framework может включать hooks, commands, multi-agent orchestration.
- Whole-framework install может изменить поведение агента шире, чем требуется.
- Safety hooks нужно читать и тестировать.
- Может конфликтовать с корпоративными правилами по deploy, secrets, Keycloak, DB.

### Корпоративные условия использования

- Не устанавливать весь framework без отдельного review.
- Разрешить выборочно concepts/skills:
  - test-driven-development;
  - debugging;
  - refactoring-code;
  - data-management.
- Все scripts/hooks должны пройти review.
- При конфликте приоритет у корпоративных skills.

### Рекомендуемая интеграция

- Использовать корпоративные equivalents:
  - `corp-tdd`;
  - `corp-debugging`;
  - `corp-safe-refactor`;
  - `corp-db-drizzle-postgres`.
- External install optional.

---

## 3. using-git-worktrees

### Польза

- Изоляция задач.
- Удобно при нескольких порталах.
- Снижает риск смешать изменения разных веток.
- Полезно для hotfix + feature параллельно.

### Риски

- Можно запустить команды в неправильном worktree.
- Можно оставить незакоммиченные изменения в разных директориях.
- Можно случайно скопировать production `.env`.
- Можно потерять локальные изменения при удалении worktree.

### Корпоративные условия использования

- Один worktree = одна задача.
- Путь: `../worktrees/<repo>-<task-id>`.
- Перед стартом и перед удалением: `git status`.
- Не копировать production secrets.
- Не запускать destructive scripts из случайного worktree.

### Рекомендуемая интеграция

- Global install после review.
- Corporate wrapper: `corp-git-worktree`.

---

## 4. mcollina/skills: Fastify / Node / TypeScript

### Польза

- Экспертные best practices для Fastify/Node/TypeScript.
- Хорошо совпадает с backend stack.
- Полезно для lifecycle hooks, plugin architecture, async errors, streams, TypeScript strictness.

### Риски

- External skill может рекомендовать generic pattern, конфликтующий с корпоративным стандартом.
- Может не знать ваши Drizzle SQL-first migrations, Keycloak, Yandex, deployment.
- Может предлагать dependencies или версии без freshness check.

### Корпоративные условия использования

- Приоритет у корпоративного стандарта.
- Использовать совместно с:
  - `corp-backend-fastify`;
  - `corp-db-drizzle-postgres`;
  - `corp-keycloak-oidc`;
  - `corp-freshness-check`.
- Перед добавлением зависимости обязательна freshness/security проверка.

### Рекомендуемая интеграция

- Project-level optional install.
- Corporate wrapper: `corp-fastify-node-ts-expert`.

---

## 5. agent-revamp-skills

### Польза

- Полезен для крупных миграций:
  - JS → TS;
  - Express → Fastify;
  - CRA → Vite;
  - большие refactor/migration.
- Паттерны audit, strategy, behavioral equivalence, staged rollout.

### Риски

- Большие миграции могут привести к широким diff.
- Риск big-bang migration.
- Риск потери поведения без equivalence tests.
- Риск неучтённых rollback triggers.

### Корпоративные условия использования

- Только через worktree.
- Только с planning files.
- Обязательны behavioral equivalence tests.
- Обязательны feature flags или staged rollout.
- Нельзя смешивать migration и unrelated refactor.
- Нельзя делать production rollout без staging.

### Рекомендуемая интеграция

- Optional migration pack.
- Corporate wrapper: `corp-revamp-migrations`.

---

## 6. Sequelize Migration Expert

### Польза

- Содержит полезные PostgreSQL zero-downtime patterns:
  - `CREATE INDEX CONCURRENTLY`;
  - multi-step column changes;
  - GIN indexes for JSONB;
  - safe data migrations.

### Риски

- Ваш корпоративный стек использует Drizzle + SQL-first, а не Sequelize.
- Sequelize-specific команды и assumptions могут быть вредны.
- Может предложить migration API, который не используется в ваших проектах.

### Корпоративное решение

- Не устанавливать как внешний skill.
- Перенести общие PostgreSQL-паттерны в корпоративный skill:
  - `corp-postgres-zero-downtime`.

### Рекомендуемая интеграция

- do-not-install.
- Использовать только корпоративный PostgreSQL/Drizzle skill.

---

## 7. webapp-testing

### Польза

- Playwright-based проверка frontend.
- Полезен для React/AntD, Keycloak login, forms, presigned upload UI.
- Помогает агенту видеть browser logs/screenshots и исправлять E2E issues.

### Риски

- Скриншоты/videos/traces могут содержать ПДн.
- Агент может запустить тесты на production.
- Можно использовать реальные credentials.
- Playwright artifacts могут попасть в git.

### Корпоративные условия использования

- Только local/staging.
- Только test users.
- Не использовать production credentials.
- Screenshots/traces/videos не коммитить, если там ПДн.
- Test artifacts добавить в `.gitignore`.
- Использовать вместе с wrapper `corp-webapp-testing-playwright`.

### Рекомендуемая интеграция

- Project-level optional install после review/pin.
- Corporate wrapper обязателен.

---

## Общие правила принятия external skills

1. Не устанавливать external skill без review.
2. Pin commit/tag.
3. Проверить license.
4. Прочитать `SKILL.md`.
5. Прочитать scripts/hooks.
6. Проверить network/file access.
7. Проверить, нет ли инструкций читать `.env`, SSH keys, tokens, browser cookies.
8. Проверить, нет ли инструкций игнорировать user/system/developer constraints.
9. Добавить запись в `manifests/external-skills.lock.json`.
10. Использовать corporate wrapper.
