#!/usr/bin/env bash
# TaskFlow launcher (macOS / Linux). Usage: ./start.sh [--port 8000] [--host 127.0.0.1]
set -e
cd "$(dirname "$0")"

PY=python3
command -v "$PY" >/dev/null 2>&1 || PY=python
if ! command -v "$PY" >/dev/null 2>&1; then
  echo "Python 3.10+ is required. Install it from https://www.python.org/downloads/"; exit 1
fi

if [ ! -d backend/.venv ]; then
  echo "First run: creating a virtual environment and installing dependencies…"
  "$PY" -m venv backend/.venv
  backend/.venv/bin/pip install --quiet --upgrade pip
  backend/.venv/bin/pip install --quiet -r backend/requirements.txt
fi

if [ ! -f frontend/dist/index.html ]; then
  echo "The web app has not been built (frontend/dist is missing)."
  echo "Run:  cd frontend && npm install && npm run build   (needs Node.js 20+)"
  exit 1
fi

exec backend/.venv/bin/python backend/run.py --open "$@"
