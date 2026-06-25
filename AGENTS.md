# Quản lý nhân viên — AGENTS.md

> File NÀY là nguồn sự thật (system of record) dùng chung cho mọi agent (Codex, Cursor, Claude Code...). Repo chính là spec: thứ gì không nằm trong repo coi như không tồn tại. Đây là BẢN ĐỒ, không phải cẩm nang.

## 1. Dự án là gì
Trang quản lý nhân viên nội bộ của công ty: CRUD nhân viên theo phòng ban, có đăng nhập admin. Chi tiết sản phẩm: `docs/PRODUCT.md`. Kiến trúc: `docs/ARCHITECTURE.md`. **Giao diện mục tiêu (UI spec): `docs/prototype/`** — bản dựng HTML/CSS tĩnh là nguồn sự thật về giao diện cho `apps/web`; mở `docs/prototype/index.html` để xem. Frontend phải nhìn TƯƠNG ĐƯƠNG prototype, KHÔNG xuất HTML thô không style.

## 2. Tech stack (CỐ ĐỊNH — không tự đổi)
- Monorepo **npm workspaces**, gốc `quan-ly-nhan-su/`, workspaces `apps/*`.
- `apps/api`: **NestJS 10 + TypeORM + MySQL 8**. Test: **Jest**. Migration: **TypeORM CLI**.
- `apps/web`: **React 18 + Vite + TypeScript**. Test: **Vitest**.
- DB: **MySQL 8** qua docker-compose (service `db`, port `3306`, db `hr`, user `hr`, pass `hr_pass`).
- Node **20** (xem `.nvmrc`).

## 3. Khởi động (chạy đúng 1 lệnh từ checkout sạch)
```bash
nvm use            # hoặc đảm bảo Node 20
cp .env.example .env
bash init.sh       # cài + verify toàn bộ, để lại clean state
```
`init.sh` chạy theo thứ tự: kiểm tra Node 20 → tạo & **nạp `.env`** → `npm install` → `npm run db:up` → chờ MySQL healthy → `npm run migration:run` → `npm run check` → `npm run lint` → `npm run test` → `npm run build`. Xanh hết = môi trường sẵn sàng.

## 4. Vòng làm việc mỗi phiên (act → observe → feedback)
1. Đọc `.claude/feature_list.json` — chọn **ĐÚNG 1** feature `status: "not-started"` mà **mọi dependency đã `done`**. Chỉ 1 feature active tại một thời điểm.
2. Đọc `progress.md` để biết phiên trước để lại gì.
3. Đặt feature đó sang `in-progress` trong `feature_list.json`.
4. Làm. Sau mỗi thay đổi đáng kể, chạy lệnh verify liên quan (mục 6).
5. Khi xong: chạy lại **toàn bộ** verify, dán bằng chứng vào trường `evidence` của feature.
6. Cập nhật `feature_list.json` (`done`), `progress.md`, `session-handoff.md` để phiên sau chạy `init.sh` là tiếp tục được.

## 5. Scope & thứ tự feature
Nguồn: `.claude/feature_list.json` (feat-001 → feat-009). DAG dependencies phải hợp lệ; không nhảy cóc qua dependency chưa `done`.

## 6. Lệnh xác minh (chạy từ gốc repo)
| Mục đích | Lệnh |
|---|---|
| Bật MySQL | `npm run db:up` |
| Chạy migration | `npm run migration:run` |
| Typecheck (api + web) | `npm run check` |
| Lint (api + web) | `npm run lint` |
| Test (jest + vitest) | `npm run test` |
| Build (api + web) | `npm run build` |
| Dev song song | `npm run dev` |
| Toàn bộ pipeline | `bash init.sh` |

## 7. Định nghĩa "DONE" (yêu cầu BẰNG CHỨNG)
Một feature chỉ `done` khi TẤT CẢ đúng:
- `npm run check` xanh (0 lỗi type).
- `npm run lint` xanh.
- `npm run test` xanh (test mới cho code mới).
- `npm run build` xanh.
- `migration:run` chạy sạch nếu feature đụng schema.
- Trường `evidence` trong `feature_list.json` có log/output thực, không phải lời hứa.

**Tách người làm khỏi người kiểm**: không tự tuyên bố done bằng cảm tính — phải dán output lệnh verify.

## 8. Ràng buộc cứng (constrain, đừng vi quản lý)
- KHÔNG đổi tech stack, tên db/user/pass/port, tên script ở `package.json` gốc.
- KHÔNG commit `.env` (chỉ commit `.env.example`).
- KHÔNG sửa schema trực tiếp trong DB — luôn qua TypeORM migration.
- **Frontend (`apps/web`) phải bám sát `docs/prototype/`**: dùng lại design tokens (`styles.css`), giữ layout app-shell (sidebar + topbar), bảng có avatar/badge/lương VND, modal Thêm/Sửa, trang đăng nhập/đăng ký. KHÔNG tự "chế" UI tối giản/không style.
- Mỗi PR phải qua được `init.sh`. Harness (các file này) là hạ tầng dùng chung, review trong PR như code.
- Để lại **clean state**: phiên sau chỉ cần `bash init.sh`.

## 9. Escalation
- DB không healthy: kiểm tra `docker compose ps`, log `docker compose logs db`, đối chiếu `.env` với `docker-compose.yml`. Probe trong `init.sh` dùng đúng `-u"$DB_USER" -p"$DB_PASS"` (mặc định `hr`/`hr_pass`), khớp healthcheck — KHÔNG dùng root mặc định (sẽ Access denied).
- **Xung đột cổng 3306**: nếu máy dev đã chạy MySQL cục bộ chiếm 3306, `npm run db:up` sẽ lỗi bind cổng. Khắc phục: đặt `DB_PORT=3307` (hoặc cổng trống khác) trong `.env`; `docker-compose.yml` map `"${DB_PORT:-3306}:3306"` và TypeORM cũng đọc `DB_PORT` từ `.env` — toàn bộ pipeline đồng bộ theo một biến.
- Migration lỗi: đọc `apps/api/src/migrations`, không xóa migration đã merge — viết migration mới.
- Verify đỏ mà không rõ nguyên nhân: ghi blocker vào `progress.md` + `session-handoff.md`, KHÔNG đánh dấu done.

## 10. Liên kết
- Sản phẩm: `docs/PRODUCT.md`
- Kiến trúc: `docs/ARCHITECTURE.md`
- **Giao diện (UI spec): `docs/prototype/` (mở `index.html`)**
- Trạng thái feature: `.claude/feature_list.json`
- Nhật ký: `progress.md` — Bàn giao: `session-handoff.md`
