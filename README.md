# My Plugins Marketplace

Marketplace плагинов для Claude Code — набор инструментов для стандартной работы над проектом.

## Установка

```
/plugin marketplace add <путь-или-url-этого-репозитория>
/plugin install expense-planner-plugin
```

## Плагины

### expense-planner-plugin

Skills:

- **commit** — коммит по Conventional Commits, описание на русском.
- **pr** — создание Pull Request через `gh CLI`.
- **standup** — отчёт по коммитам автора за последние 24 часа.
- **unit-test-backend** — unit-тест для файла backend (Nest.js) по пути.
- **visual-check** — проверка вёрстки frontend (Next.js) через Playwright MCP.

Hooks:

- уведомление в macOS, когда Claude ждёт ввода;
- блокировка правок защищённых файлов (`.env`, `prisma/migrations`, `package-lock.json`);
- автоформатирование и линт изменённых `.ts`-файлов после правок.
