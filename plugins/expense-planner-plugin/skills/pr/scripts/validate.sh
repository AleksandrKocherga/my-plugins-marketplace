#!/bin/bash
# usage: validate.sh [base]   (base по умолчанию main)
# Проверяет, что из текущей ветки можно открыть PR, и печатает контекст для title/body.
set -euo pipefail

BASE="${1:-main}"
CURRENT=$(git branch --show-current)

if [ "$CURRENT" = "$BASE" ]; then
  echo "Нельзя создавать PR: текущая ветка совпадает с базовой ($BASE)." >&2
  exit 2
fi
if [ "$CURRENT" = "main" ] || [ "$CURRENT" = "develop" ]; then
  echo "Нельзя создавать PR из ветки $CURRENT. Создай feature-ветку." >&2
  exit 2
fi

COMMITS=$(git log "$BASE..HEAD" --oneline | wc -l | tr -d ' ')
if [ "$COMMITS" -eq 0 ]; then
  echo "Нет коммитов относительно $BASE." >&2
  exit 2
fi

# Контекст ниже переиспользуется для title/body — отдельно git log/diff гонять не нужно.
echo "## Ветка"
echo "$CURRENT → $BASE ($COMMITS коммит(ов))"
echo
echo "## Коммиты"
git log "$BASE..HEAD" --pretty='- %s'
echo
echo "## Изменённые файлы"
git diff "$BASE...HEAD" --stat
