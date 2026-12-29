#!/bin/sh
set -eu
cd "$(dirname "$0")/backend"
[ -f .env ] || cp .env.example .env
if [ ! -d venv ]; then python3 -m venv venv; fi
. venv/bin/activate
python -m pip install --upgrade pip
pip install -r requirements.txt
echo "Miqla est prêt : http://127.0.0.1:8000"
uvicorn main:app --host 0.0.0.0 --port 8000
