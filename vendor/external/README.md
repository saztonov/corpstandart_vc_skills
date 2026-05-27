# vendor/external

Эта папка предназначена для vetted snapshots внешних skills.

В текущем архиве внешний код НЕ включён, потому что его нужно скачивать по зафиксированным commit SHA.

Процесс:

1. Заполнить `manifests/external-skills.lock.json` конкретными commit SHA.
2. Запустить `python scripts/vendor_external_skills.py`.
3. Проверить `vendor/external/*/SECURITY_REVIEW.md`.
4. После review скопировать approved skills в `dist/skills` или оставить как optional vendor source.
5. Закоммитить vendor snapshot, если принято решение хранить внешний код внутри корпоративного repo.

Внешний код нельзя обновлять по `main/master` без нового security review.
