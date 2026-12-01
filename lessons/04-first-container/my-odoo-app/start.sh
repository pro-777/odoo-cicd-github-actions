#!/usr/bin/env bash
# تشغيل المرحلة بأمر واحد: فحص + تجهيز .venv (إن لزم) + تشغيل الحاويات
set -e
cd "$(dirname "$0")"

./check.sh

# بيئة أدوات التطوير المعزولة داخل مجلد المشروع (من المرحلة 2 فصاعدًا)
if [ -f requirements-dev.txt ]; then
  if [ ! -d .venv ]; then
    echo "== Creating local virtualenv: .venv"
    (python3 -m venv .venv 2>/dev/null) || python -m venv .venv
  fi
  # macOS/Linux ثم Windows (Git Bash)
  source .venv/bin/activate 2>/dev/null || source .venv/Scripts/activate
  python -m pip install --quiet --upgrade pip
  pip install --quiet -r requirements-dev.txt
  pre-commit install >/dev/null 2>&1 || true
  echo "✅ Dev tools ready in .venv (pre-commit hook installed)"
fi

echo "== Starting the Odoo stack ..."
docker compose -f docker-compose.local.yml up -d
echo ""
echo "✅ Stack is up → open: http://localhost:8069"
echo "   Follow logs:  docker compose -f docker-compose.local.yml logs -f odoo"
echo "   Stop stack:   ./stop.sh   (data is kept in volumes)"
