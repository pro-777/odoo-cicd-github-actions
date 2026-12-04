#!/usr/bin/env bash
# إيقاف حاويات هذه المرحلة — البيانات تبقى محفوظة في الـ volumes
set -e
cd "$(dirname "$0")"
docker compose -f docker-compose.local.yml down
echo "✅ Stack stopped. Data volumes are preserved."
echo "   (Danger zone: 'docker compose -f docker-compose.local.yml down -v' deletes data too)"
