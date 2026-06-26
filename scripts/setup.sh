#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

echo "==> Python venv"
if ! python3 -m venv --help >/dev/null 2>&1; then
  echo "Install python3-venv first, e.g.: sudo apt install python3-venv"
  exit 1
fi
python3 -m venv .venv
.venv/bin/pip install --upgrade pip
.venv/bin/pip install -r requirements.txt

echo "==> Data directories"
mkdir -p _data projetos

echo "==> Environment file"
if [[ ! -f .env ]]; then
  cp .env.example .env
  echo "Created .env from .env.example"
else
  echo ".env already exists, skipping"
fi

echo "==> PostgreSQL (optional, for auth)"
if command -v psql >/dev/null 2>&1; then
  if sudo -u postgres psql -tAc "SELECT 1 FROM pg_roles WHERE rolname='latamsellers'" | grep -q 1; then
    echo "PostgreSQL user latamsellers already exists"
  else
    sudo -u postgres psql -c "CREATE USER latamsellers WITH PASSWORD 'latamsellers' CREATEDB;" || true
    sudo -u postgres psql -c "CREATE DATABASE latamsellers OWNER latamsellers;" || true
    echo "Created PostgreSQL user/database latamsellers"
  fi
else
  echo "PostgreSQL not found. Install it or set DATABASE_URL in .env manually."
fi

echo
echo "Setup complete."
echo "Run the app: ./scripts/dev.sh"
