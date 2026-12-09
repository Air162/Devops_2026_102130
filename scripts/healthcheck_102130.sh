#!/usr/bin/env bash
set -e

COMPOSE_FILE="docker-compose_102130.yml"

echo "=== 1. TRANG THAI CONTAINER (102130) ==="
docker compose -f "$COMPOSE_FILE" ps

echo ""
echo "=== 2. KIEM TRA ENDPOINT HTTP ==="
printf "Frontend (http://localhost:3000): "
curl -s -o /dev/null -w "HTTP %{http_code}\n" http://localhost:3000

printf "Backend Health (http://localhost:4000/api/health): "
curl -s http://localhost:4000/api/health
echo ""

printf "Backend News (http://localhost:4000/api/news): "
curl -s -o /dev/null -w "HTTP %{http_code}\n" http://localhost:4000/api/news

printf "Auth Service (http://localhost:5000): "
curl -s -o /dev/null -w "HTTP %{http_code}\n" http://localhost:5000

echo ""
echo "=== 3. TAI NGUYEN CPU / RAM (DOCKER STATS) ==="
docker stats --no-stream --format "table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}\t{{.NetIO}}" \
  vimaru_auth_102130 vimaru_backend_102130 vimaru_frontend_102130
