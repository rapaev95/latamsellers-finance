#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if [[ ! -d .venv ]]; then
  echo "Virtualenv not found. Run ./scripts/setup.sh first."
  exit 1
fi

if [[ -f .env ]]; then
  set -a
  # shellcheck disable=SC1091
  source .env
  set +a
fi

if [[ -z "${DATABASE_URL:-}" && -z "${DATABASE_PUBLIC_URL:-}" ]]; then
  echo "Warning: DATABASE_URL is not set — login/registration will not work."
fi

exec .venv/bin/streamlit run app.py \
  --server.enableCORS false \
  --server.enableXsrfProtection false
