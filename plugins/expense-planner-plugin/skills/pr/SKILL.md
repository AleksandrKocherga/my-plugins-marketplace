---
name: pr
description:
  Создать Pull Request в этом репозитории через gh CLI по принятым правилам — Conventional Commits в title, описание на русском, base = target branch. Используй, когда пользователь просит создать PR. Принимает аргументы title (заголовок PR. Если не передан явно, сформировать по Conventional Commits на
  основе содержимого коммитов ветки) и target branch (по умолчанию target branch — main).
argument-hint: "[title] [base_branch]"
arguments: [title, base_branch]
allowed-tools: Bash(git *), Bash(gh *), Bash(bash *)
effort: low
---

# Pull Request в проекте expense-planner

## Аргументы

Позиционные аргументы парсятся по shell-правилам кавычек — многословный title передавай в
кавычках: `/pr "Заголовок PR" main`. Запятая как разделитель **не используется**.

- `title` = `$title` — заголовок PR. Если `$title` не передан — сформировать по
  Conventional Commits на основе коммитов ветки (см. "Заголовок (title)").
- `base_branch` = `$base_branch` — целевая ветка. Если `$base_branch` не передан — `main`.

## Контекст
Валидация ветки + git log/diff: !bash "$CLAUDE_SKILL_DIR/scripts/validate.sh" "$base_branch"

Если скрипт завершился с ошибкой (exit ≠ 0) — PR не создавать, показать причину пользователю.
Вывод скрипта (коммиты + изменённые файлы) — это исходник для title и body, отдельно
`git log`/`git diff` повторно гонять не нужно.

## Порядок действий

1. По выводу `validate.sh` собрать **title** (см. "Заголовок") и **body** (см. "Описание" +
   структура в `template.md`, готовый пример — `examples/good.pr.md`).
2. Прогнать проверки — скрипт сам упадёт при провале lint/typecheck:
   ```bash
   bash "$CLAUDE_SKILL_DIR/scripts/checks.sh"
   ```
3. Сохранить готовый body во временный `.md`-файл через редактор (Write), **без** shell-кавычек —
   так markdown с `бэктиками` и кавычками не нужно экранировать.
4. Запушить ветку и создать PR (тело уходит из файла через stdin):
   ```bash
   bash "$CLAUDE_SKILL_DIR/scripts/create-pr.sh" "<base_branch>" "<title>" < /путь/к/body.md
   ```
   Скрипт сам делает `git push -u origin HEAD`; если PR для ветки уже существует — печатает
   ссылку и выходит без создания.

## Заголовок (title)

- По **Conventional Commits** (`feat: …`, `fix: …`, `chore: …`, `docs: …`), как у коммитов.
- Если коммиты ветки разнотипные, выбрать тип по приоритету: `feat` > `fix` > `docs` > `chore`
  (важность для пользователя/ревьюера важнее порядка коммитов).

## Описание (body)

Опирается на вывод `validate.sh` (коммиты + изменённые файлы), структура — в `template.md`:

- что реализовано;
- добавленные/изменённые HTTP-эндпоинты (метод + путь) — бэкенд-эндпоинты живут в
  `*/`-контроллерах (`@Controller` + `@Get/@Post/...`);
- как проверить;
- заметки по миграциям и безопасности (если применимо).

## Запрещено

- Не использовать `--force`-пуши в `main`.
- Не мерджить PR самостоятельно — только создавать.
