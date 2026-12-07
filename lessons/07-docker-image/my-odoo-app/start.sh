#!/usr/bin/env bash
# تشغيل المرحلة بأمر واحد: فحص + تجهيز .venv (إن لزم) + تشغيل الحاويات
set -e
cd "$(dirname "$0")"

./check.sh

# بيئة أدوات التطوير المعزولة داخل مجلد المشروع (من المرحلة 2 فصاعدًا)
if [ -f requirements-dev.txt ]; then
  # أدوات التطوير محتاجة Python 3.10 أو أحدث (Python اللي جاي مع macOS نسخته 3.9)
  ok_py() { "$1" -c 'import sys; sys.exit(0 if sys.version_info >= (3, 10) else 1)' >/dev/null 2>&1; }
  PY=""
  for c in python3.14 python3.13 python3.12 python3.11 python3.10 python3 python; do
    if command -v "$c" >/dev/null 2>&1 && ok_py "$c"; then PY="$c"; break; fi
  done
  if [ -z "$PY" ]; then
    echo "❌ The dev tools need Python 3.10 or newer, and this machine does not have it."
    echo "   → Mac:     brew install python   (or the installer from https://www.python.org/downloads/)"
    echo "   → Windows: the installer from https://www.python.org/downloads/ (tick 'Add python.exe to PATH')"
    echo "   → Linux:   sudo apt install python3 python3-venv"
    exit 1
  fi
  # .venv قديم معمول بـ Python أقدم من 3.10؟ نعمله من جديد
  if [ -d .venv ] && ! { ok_py .venv/bin/python || ok_py .venv/Scripts/python; }; then
    echo "== .venv was made with an old Python: making it again"
    rm -rf .venv
  fi
  if [ ! -d .venv ]; then
    echo "== Creating local virtualenv: .venv ($("$PY" --version))"
    "$PY" -m venv .venv
  fi
  # macOS/Linux ثم Windows (Git Bash)
  source .venv/bin/activate 2>/dev/null || source .venv/Scripts/activate
  python -m pip install --quiet --upgrade pip
  pip install --quiet -r requirements-dev.txt
  # الـ hook بيتسطّب جوه .git، فلازم المجلد يبقى git repo الأول (git init)
  if git rev-parse --git-dir >/dev/null 2>&1; then
    if pre-commit install >/dev/null; then
      echo "✅ Dev tools ready in .venv (pre-commit hook installed)"
    else
      echo "⚠️  Dev tools ready in .venv, but 'pre-commit install' failed"
    fi
  else
    echo "⚠️  Dev tools ready in .venv, but this folder is not a git repo yet."
    echo "   Run: git init -b 20.0   then ./start.sh again to install the pre-commit hook."
  fi
fi

echo "== Starting the Odoo stack ..."
docker compose -f docker-compose.local.yml up -d
echo ""
echo "✅ Stack is up → open: http://localhost:8069"
echo "   Follow logs:  docker compose -f docker-compose.local.yml logs -f odoo"
echo "   Stop stack:   ./stop.sh   (data is kept in volumes)"
