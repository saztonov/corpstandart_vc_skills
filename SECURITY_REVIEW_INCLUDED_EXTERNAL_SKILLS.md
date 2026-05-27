# Security review включённых внешних skills

Дата: 2026-05-27

## Общее решение

В финальный архив включены внешние skills из загруженных архивов:

- planning-with-files — включён полностью с инструментами;
- anthropics/skills — включены `webapp-testing` и `skill-creator`;
- mcollina/skills — включены `fastify`, `node`, `typescript-magician`;
- claude-agentic-framework — полный snapshot включён в `vendor/external`, активный `dist/skills` содержит только выбранные engineering/security/architecture/operations skills с префиксом `agentic-`;
- Sequelize Migration Expert — исключён по решению; корпоративный аналог: `corp-postgres-zero-downtime`.

## Важное ограничение

Загруженные архивы являются branch snapshots (`main`/`master`), а не commit-pinned archives. Для корпоративного production-релиза рекомендуется заменить их на zip конкретного commit SHA.

Для воспроизводимости в `manifests/external-skills.lock.json` записаны SHA256 загруженных zip-архивов.

## Результаты автоматического сканирования

```json
{
  "planning-with-files-full": {
    "total_matches": 553,
    "by_pattern": {
      "git_push": 18,
      "network_url": 349,
      "eval": 42,
      "rm_rf": 23,
      "download": 1,
      "delete_ps": 8,
      "read_env": 64,
      "python_subprocess": 45,
      "sudo": 3
    },
    "sample": [
      {
        "file": "AGENTS.md",
        "line": 27,
        "pattern": "git_push",
        "text": "9. `git commit`, `git tag vX.Y.Z`, `git push origin master`, `git push origin vX.Y.Z`."
      },
      {
        "file": "AGENTS.md",
        "line": 27,
        "pattern": "git_push",
        "text": "9. `git commit`, `git tag vX.Y.Z`, `git push origin master`, `git push origin vX.Y.Z`."
      },
      {
        "file": "AGENTS.md",
        "line": 88,
        "pattern": "network_url",
        "text": "**[Name](https://github.com/handle)** — [PR #N](link) / [Issue #N](link)"
      },
      {
        "file": "CHANGELOG.md",
        "line": 115,
        "pattern": "git_push",
        "text": "- **Pi extension dangerous-command list uses word-boundary regex** (item #5). `runtime.ts` `isDangerousBashCommand` used substring matching against a flat list including `\"git push\"`. Every benign `git push origin <branc"
      },
      {
        "file": "CHANGELOG.md",
        "line": 115,
        "pattern": "git_push",
        "text": "- **Pi extension dangerous-command list uses word-boundary regex** (item #5). `runtime.ts` `isDangerousBashCommand` used substring matching against a flat list including `\"git push\"`. Every benign `git push origin <branc"
      },
      {
        "file": "CHANGELOG.md",
        "line": 115,
        "pattern": "git_push",
        "text": "- **Pi extension dangerous-command list uses word-boundary regex** (item #5). `runtime.ts` `isDangerousBashCommand` used substring matching against a flat list including `\"git push\"`. Every benign `git push origin <branc"
      },
      {
        "file": "CHANGELOG.md",
        "line": 512,
        "pattern": "eval",
        "text": "- **Technical article** — [docs/article.md](docs/article.md): full write-up of the security analysis, fix, and eval methodology"
      },
      {
        "file": "CHANGELOG.md",
        "line": 904,
        "pattern": "network_url",
        "text": "- SKILL.md frontmatter now follows [Agent Skills Specification](https://agentskills.io/specification)"
      },
      {
        "file": "CHANGELOG.md",
        "line": 974,
        "pattern": "network_url",
        "text": "- [obra/superpowers](https://github.com/obra/superpowers) repository"
      },
      {
        "file": "CHANGELOG.md",
        "line": 1266,
        "pattern": "network_url",
        "text": "This project follows [Semantic Versioning](https://semver.org/):"
      },
      {
        "file": "CONTRIBUTING.md",
        "line": 12,
        "pattern": "network_url",
        "text": "git clone https://github.com/YOUR-USERNAME/planning-with-files.git"
      },
      {
        "file": "CONTRIBUTING.md",
        "line": 19,
        "pattern": "network_url",
        "text": "git remote add upstream https://github.com/OthmanAdi/planning-with-files.git"
      },
      {
        "file": "CONTRIBUTORS.md",
        "line": 7,
        "pattern": "network_url",
        "text": "- **[Ahmad Othman Ammar Adi](https://github.com/OthmanAdi)** - Original creator and maintainer"
      },
      {
        "file": "CONTRIBUTORS.md",
        "line": 15,
        "pattern": "network_url",
        "text": "- **[@kaichen](https://github.com/kaichen)** - [PR #9](https://github.com/OthmanAdi/planning-with-files/pull/9)"
      },
      {
        "file": "CONTRIBUTORS.md",
        "line": 15,
        "pattern": "network_url",
        "text": "- **[@kaichen](https://github.com/kaichen)** - [PR #9](https://github.com/OthmanAdi/planning-with-files/pull/9)"
      },
      {
        "file": "CONTRIBUTORS.md",
        "line": 21,
        "pattern": "network_url",
        "text": "- **[@fuahyo](https://github.com/fuahyo)** - [PR #12](https://github.com/OthmanAdi/planning-with-files/pull/12)"
      },
      {
        "file": "CONTRIBUTORS.md",
        "line": 21,
        "pattern": "network_url",
        "text": "- **[@fuahyo](https://github.com/fuahyo)** - [PR #12](https://github.com/OthmanAdi/planning-with-files/pull/12)"
      },
      {
        "file": "CONTRIBUTORS.md",
        "line": 28,
        "pattern": "network_url",
        "text": "- **[@lasmarois](https://github.com/lasmarois)** - [PR #33](https://github.com/OthmanAdi/planning-with-files/pull/33), [PR #37](https://github.com/OthmanAdi/planning-with-files/pull/37)"
      },
      {
        "file": "CONTRIBUTORS.md",
        "line": 28,
        "pattern": "network_url",
        "text": "- **[@lasmarois](https://github.com/lasmarois)** - [PR #33](https://github.com/OthmanAdi/planning-with-files/pull/33), [PR #37](https://github.com/OthmanAdi/planning-with-files/pull/37)"
      },
      {
        "file": "CONTRIBUTORS.md",
        "line": 28,
        "pattern": "network_url",
        "text": "- **[@lasmarois](https://github.com/lasmarois)** - [PR #33](https://github.com/OthmanAdi/planning-with-files/pull/33), [PR #37](https://github.com/OthmanAdi/planning-with-files/pull/37)"
      },
      {
        "file": "CONTRIBUTORS.md",
        "line": 36,
        "pattern": "network_url",
        "text": "- **[@aimasteracc](https://github.com/aimasteracc)** - [PR #30](https://github.com/OthmanAdi/planning-with-files/pull/30)"
      },
      {
        "file": "CONTRIBUTORS.md",
        "line": 36,
        "pattern": "network_url",
        "text": "- **[@aimasteracc](https://github.com/aimasteracc)** - [PR #30](https://github.com/OthmanAdi/planning-with-files/pull/30)"
      },
      {
        "file": "CONTRIBUTORS.md",
        "line": 43,
        "pattern": "network_url",
        "text": "- **[@SaladDay](https://github.com/SaladDay)** - [PR #57](https://github.com/OthmanAdi/planning-with-files/pull/57)"
      },
      {
        "file": "CONTRIBUTORS.md",
        "line": 43,
        "pattern": "network_url",
        "text": "- **[@SaladDay](https://github.com/SaladDay)** - [PR #57](https://github.com/OthmanAdi/planning-with-files/pull/57)"
      },
      {
        "file": "CONTRIBUTORS.md",
        "line": 49,
        "pattern": "network_url",
        "text": "- **[@murphyXu](https://github.com/murphyXu)** - [PR #56](https://github.com/OthmanAdi/planning-with-files/pull/56)"
      },
      {
        "file": "CONTRIBUTORS.md",
        "line": 49,
        "pattern": "network_url",
        "text": "- **[@murphyXu](https://github.com/murphyXu)** - [PR #56](https://github.com/OthmanAdi/planning-with-files/pull/56)"
      },
      {
        "file": "CONTRIBUTORS.md",
        "line": 56,
        "pattern": "network_url",
        "text": "- **[@ZWkang](https://github.com/ZWkang)** - [PR #60](https://github.com/OthmanAdi/planning-with-files/pull/60)"
      },
      {
        "file": "CONTRIBUTORS.md",
        "line": 56,
        "pattern": "network_url",
        "text": "- **[@ZWkang](https://github.com/ZWkang)** - [PR #60](https://github.com/OthmanAdi/planning-with-files/pull/60)"
      },
      {
        "file": "CONTRIBUTORS.md",
        "line": 63,
        "pattern": "network_url",
        "text": "- **[@EListenX](https://github.com/EListenX)** (Yi Chenxi) - [PR #112](https://github.com/OthmanAdi/planning-with-files/pull/112)"
      },
      {
        "file": "CONTRIBUTORS.md",
        "line": 63,
        "pattern": "network_url",
        "text": "- **[@EListenX](https://github.com/EListenX)** (Yi Chenxi) - [PR #112](https://github.com/OthmanAdi/planning-with-files/pull/112)"
      }
    ]
  },
  "anthropics-selected": {
    "total_matches": 106,
    "by_pattern": {
      "network_url": 11,
      "eval": 74,
      "python_subprocess": 19,
      "read_env": 2
    },
    "sample": [
      {
        "file": "webapp-testing/LICENSE.txt",
        "line": 4,
        "pattern": "network_url",
        "text": "http://www.apache.org/licenses/"
      },
      {
        "file": "webapp-testing/LICENSE.txt",
        "line": 196,
        "pattern": "network_url",
        "text": "http://www.apache.org/licenses/LICENSE-2.0"
      },
      {
        "file": "webapp-testing/SKILL.md",
        "line": 59,
        "pattern": "network_url",
        "text": "page.goto('http://localhost:5173') # Server already running and ready"
      },
      {
        "file": "skill-creator/LICENSE.txt",
        "line": 4,
        "pattern": "network_url",
        "text": "http://www.apache.org/licenses/"
      },
      {
        "file": "skill-creator/LICENSE.txt",
        "line": 196,
        "pattern": "network_url",
        "text": "http://www.apache.org/licenses/LICENSE-2.0"
      },
      {
        "file": "skill-creator/SKILL.md",
        "line": 17,
        "pattern": "eval",
        "text": "- Use the `eval-viewer/generate_review.py` script to show the user the results for them to look at, and also let them look at the quantitative metrics"
      },
      {
        "file": "skill-creator/SKILL.md",
        "line": 24,
        "pattern": "eval",
        "text": "On the other hand, maybe they already have a draft of the skill. In this case you can go straight to the eval/iterate part of the loop."
      },
      {
        "file": "skill-creator/SKILL.md",
        "line": 167,
        "pattern": "eval",
        "text": "Put results in `<skill-name>-workspace/` as a sibling to the skill directory. Within the workspace, organize results by iteration (`iteration-1/`, `iteration-2/`, etc.) and within that, each test case gets a directory (`"
      },
      {
        "file": "skill-creator/SKILL.md",
        "line": 167,
        "pattern": "eval",
        "text": "Put results in `<skill-name>-workspace/` as a sibling to the skill directory. Within the workspace, organize results by iteration (`iteration-1/`, `iteration-2/`, etc.) and within that, each test case gets a directory (`"
      },
      {
        "file": "skill-creator/SKILL.md",
        "line": 178,
        "pattern": "eval",
        "text": "- Task: <eval prompt>"
      },
      {
        "file": "skill-creator/SKILL.md",
        "line": 179,
        "pattern": "eval",
        "text": "- Input files: <eval files if any, or \"none\">"
      },
      {
        "file": "skill-creator/SKILL.md",
        "line": 180,
        "pattern": "eval",
        "text": "- Save outputs to: <workspace>/iteration-<N>/eval-<ID>/with_skill/outputs/"
      },
      {
        "file": "skill-creator/SKILL.md",
        "line": 188,
        "pattern": "eval",
        "text": "Write an `eval_metadata.json` for each test case (assertions can be empty for now). Give each eval a descriptive name based on what it's testing — not just \"eval-0\". Use this name for the directory too. If this iteration"
      },
      {
        "file": "skill-creator/SKILL.md",
        "line": 188,
        "pattern": "eval",
        "text": "Write an `eval_metadata.json` for each test case (assertions can be empty for now). Give each eval a descriptive name based on what it's testing — not just \"eval-0\". Use this name for the directory too. If this iteration"
      },
      {
        "file": "skill-creator/SKILL.md",
        "line": 188,
        "pattern": "eval",
        "text": "Write an `eval_metadata.json` for each test case (assertions can be empty for now). Give each eval a descriptive name based on what it's testing — not just \"eval-0\". Use this name for the directory too. If this iteration"
      },
      {
        "file": "skill-creator/SKILL.md",
        "line": 188,
        "pattern": "eval",
        "text": "Write an `eval_metadata.json` for each test case (assertions can be empty for now). Give each eval a descriptive name based on what it's testing — not just \"eval-0\". Use this name for the directory too. If this iteration"
      },
      {
        "file": "skill-creator/SKILL.md",
        "line": 238,
        "pattern"
```

## Решения по рискам

### planning-with-files

Статус: approved-with-wrapper.

Включён полностью. Найдены file-write scripts, planning hooks/tools и команды работы с planning state. Сетевых download/exec сценариев в активном dist-skill не выявлено. Использовать вместе с `corp-planning`.

Ограничения:

- не писать секреты и ПДн в planning files;
- перед commit проверять `.planning/`, `.ai/`, `task_plan.md`, `findings.md`, `progress.md`;
- hooks включать только после отдельного review.

### anthropics/webapp-testing

Статус: approved-with-wrapper.

Включён `webapp-testing`. Найден helper script `scripts/with_server.py`, который запускает серверные команды через `shell=True`. Это допустимо только в local/staging и только с явно заданными командами.

Ограничения:

- не использовать production credentials;
- не запускать против production без отдельного разрешения;
- screenshots/traces/videos не коммитить, если там ПДн;
- использовать вместе с `corp-webapp-testing-playwright`.

### anthropics/skill-creator

Статус: approved-with-wrapper.

Включён для создания новых skills. Каждый новый skill должен пройти review.

### mcollina/skills

Статус: approved-with-wrapper.

Включены `fastify`, `node`, `typescript-magician`. Не включены остальные skills, включая oauth/octocat/benchmarking, чтобы не расширять scope. В исходном репозитории обнаружен пример `curl | sh` в docs benchmark; он не включён в active dist.

Ограничения:

- приоритет у corporate skills;
- перед добавлением зависимостей использовать `corp-freshness-check`.

### claude-agentic-framework

Статус: vendor-full + selected-active.

Полный framework включён в vendor, но не устанавливается автоматически. Автоматический scan выявил:

- инструкции `git push` в AGENTS.md/CLAUDE.md;
- installer examples `curl | bash`;
- MCP/settings/hooks;
- permission settings;
- dangerous-command examples.

Поэтому активированы только selected skills с префиксом `agentic-`. Full framework нельзя устанавливать как `.claude/` целиком без отдельного review.


Статус: excluded-quarantine.

Архив не предоставлен из-за antivirus detection. Публичный поиск не позволил надёжно определить конкретный заражённый skill. До предоставления clean pinned snapshot весь источник исключён.

## Общие запреты

- Не запускать external installer scripts.
- Не устанавливать full framework configs/hooks/MCP без отдельного review.
- Не использовать production credentials в E2E или Playwright.
- Не читать `.env`, `.ssh`, browser profiles, cookies.
- Не выполнять `git push` автоматически.
