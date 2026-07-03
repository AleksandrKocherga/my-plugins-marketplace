#!/bin/bash
# Прогон проверок перед PR: lint обоих воркспейсов + typecheck frontend и backend.
# Любой провал → ненулевой код выхода, PR создавать нельзя.
set -euo pipefail

ROOT=$(git rev-parse --show-toplevel)
cd "$ROOT"

echo "== npm run lint =="
npm run lint

echo "== tsc --noEmit (frontend) =="
( cd frontend && npx tsc --noEmit )

echo "== tsc --noEmit (backend) =="
( cd backend && npx tsc --noEmit )

echo "Все проверки пройдены."
