# Corporate wrapper note

Этот внешний skill включён полностью с инструментами planning-with-files.

Корпоративные ограничения:

- Не записывать секреты, токены, production IP, ПДн в planning files.
- Предпочитать `.ai/` или `.planning/` и проверять файлы перед commit.
- Не включать auto-hooks в production repos без review.
- Использовать вместе с `corp-planning`.
