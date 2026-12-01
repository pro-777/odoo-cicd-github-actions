#!/usr/bin/env bash
# فحص الجاهزية قبل التشغيل — يعمل على Linux / macOS / Windows (Git Bash)
set -e

echo "== [1/2] Is Docker running?"
if ! docker info >/dev/null 2>&1; then
  echo "❌ Docker daemon is not running."
  echo "   → Windows/Mac: start Docker Desktop and wait for the whale icon."
  echo "   → Linux:       sudo systemctl start docker"
  exit 1
fi
echo "✅ Docker is running"

echo "== [2/2] Is port 8069 free?"
BUSY=$(docker ps --format '{{.Names}}\t{{.Ports}}' | grep '8069->' || true)
if [ -n "$BUSY" ]; then
  echo "⚠️  Port 8069 is already used by a running container:"
  echo "$BUSY" | sed 's/^/   - /'
  echo "   → Stop it first: run ./stop.sh inside that step's odoo-app folder,"
  echo "     or: docker stop <container-name>"
  exit 1
fi
echo "✅ Port 8069 is free"
