#!/bin/bash
# usage: create-pr.sh <base> <title>   (тело PR читается из stdin)
# Тело передаётся через stdin/--body-file, поэтому markdown с кавычками и `бэктиками`
# не нужно экранировать в shell.
set -euo pipefail

BASE="${1:?Укажи базовую ветку первым аргументом}"
TITLE="${2:?Укажи заголовок PR вторым аргументом}"

git push -u origin HEAD

EXISTING=$(gh pr view --json url --jq .url 2>/dev/null || true)
if [ -n "$EXISTING" ]; then
  echo "PR для этой ветки уже существует: $EXISTING"
  exit 0
fi

gh pr create --base "$BASE" --title "$TITLE" --body-file -
