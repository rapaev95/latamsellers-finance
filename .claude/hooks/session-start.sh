#!/usr/bin/env bash
set -uo pipefail
cd "$(dirname "$0")/../.." || exit 0
if ! python3 -c "import streamlit" >/dev/null 2>&1; then
  echo "Installing finance dependencies..."
  pip3 install -q -r requirements.txt 2>&1 | tail -3 || true
fi
echo "finance ready: python -m streamlit run app.py (port 8501)"
exit 0
