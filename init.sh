#!/usr/bin/env bash
# init.sh — Phản hồi (Feedback) + Môi trường: cài đặt & verify toàn bộ từ checkout sạch.
# Phải khớp 100% với scripts trong package.json gốc.
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"

bold() { printf '\033[1m%s\033[0m\n' "$1"; }
step() { printf '\n\033[1;34m==> %s\033[0m\n' "$1"; }

# ---------------------------------------------------------------------------
step "1/9 Kiểm tra Node 20"
if ! command -v node >/dev/null 2>&1; then
  echo "Lỗi: chưa có Node. Cài Node 20 (xem .nvmrc) rồi chạy lại." >&2
  exit 1
fi
NODE_MAJOR="$(node -p 'process.versions.node.split(".")[0]')"
if [ "$NODE_MAJOR" != "20" ]; then
  echo "Lỗi: cần Node 20 (đang dùng $(node -v)). Chạy: nvm use" >&2
  exit 1
fi
echo "Node $(node -v) OK"

# ---------------------------------------------------------------------------
step "2/9 Chuẩn bị .env"
if [ ! -f .env ]; then
  cp .env.example .env
  echo "Đã tạo .env từ .env.example"
else
  echo ".env đã tồn tại — giữ nguyên"
fi

# Nạp .env vào môi trường để các bước sau dùng đúng cấu hình thật
# (DB_HOST/DB_PORT/DB_USER/DB_PASS/DB_NAME) — khớp AGENTS.md/ARCHITECTURE.md.
set -a
# shellcheck disable=SC1091
. ./.env
set +a

# ---------------------------------------------------------------------------
step "3/9 npm install (workspaces)"
npm install

# ---------------------------------------------------------------------------
step "4/9 npm run db:up (MySQL 8 qua docker-compose)"
npm run db:up

# ---------------------------------------------------------------------------
step "5/9 Chờ MySQL healthy"
# Probe khớp healthcheck trong docker-compose.yml (dùng -u hr -phr_pass),
# KHÔNG dùng root mặc định (sẽ Access denied vì MYSQL_ROOT_PASSWORD=hr_root_pass).
DB_HOST="${DB_HOST:-127.0.0.1}"
DB_PORT="${DB_PORT:-3306}"
DB_USER="${DB_USER:-hr}"
DB_PASS="${DB_PASS:-hr_pass}"
ATTEMPTS=60
until docker compose exec -T db \
        mysqladmin ping -h 127.0.0.1 -u"$DB_USER" -p"$DB_PASS" --silent >/dev/null 2>&1; do
  ATTEMPTS=$((ATTEMPTS - 1))
  if [ "$ATTEMPTS" -le 0 ]; then
    echo "Lỗi: MySQL không healthy sau khi chờ. Xem: docker compose logs db" >&2
    exit 1
  fi
  printf '.'
  sleep 2
done
echo ""
echo "MySQL healthy (db=${DB_NAME:-hr}, host=${DB_HOST}, port=${DB_PORT}, user=${DB_USER})"

# ---------------------------------------------------------------------------
step "6/9 npm run migration:run (TypeORM)"
npm run migration:run

# ---------------------------------------------------------------------------
step "7/9 npm run check (typecheck api + web)"
npm run check

step "8/9 npm run lint && npm run test (jest + vitest)"
npm run lint
npm run test

step "9/9 npm run build (api + web)"
npm run build

# ---------------------------------------------------------------------------
bold ""
bold "================ HARNESS XANH ================"
cat <<'EOF'

Môi trường đã sẵn sàng và clean state.

Bước tiếp theo:
  1. Mở .claude/feature_list.json — chọn ĐÚNG 1 feature status "not-started"
     mà mọi dependency đã "done" (bắt đầu: feat-001).
  2. Đặt feature đó sang "in-progress".
  3. Làm feature. Sau mỗi thay đổi đáng kể, chạy lại lệnh verify liên quan:
       npm run check && npm run lint && npm run test && npm run build
  4. Khi xong: chạy lại `bash init.sh`, dán output vào trường "evidence".
  5. Cập nhật feature_list.json (done), progress.md, session-handoff.md.

Dev song song:  npm run dev
EOF
