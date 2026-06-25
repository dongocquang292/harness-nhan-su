# Progress — Quản lý nhân viên

> Nhật ký phiên. Cập nhật cuối mỗi phiên. Nguồn sự thật về scope là `.claude/feature_list.json`; file này là dòng thời gian con người đọc.

## Trạng thái hiện tại
- **Feature active**: `feat-001` Project setup (`in-progress`).
- **Đã done**: (chưa có)
- **Tiếp theo**: `feat-002` Kết nối DB + cấu hình TypeORM (chờ feat-001 done).

## Blockers
- (chưa có)

## Nhật ký phiên

### Phiên 0 — Khởi tạo harness (2026-06-24)
- **Done**: dựng bộ harness (AGENTS.md, CLAUDE.md, feature_list.json, init.sh, docker-compose.yml, .nvmrc, .env.example, docs/).
- **In-progress**: `feat-001` Project setup — cần tạo `package.json` của `apps/api` và `apps/web`, cài deps, xác minh `bash init.sh` xanh từ checkout sạch.
- **Next**: hoàn tất feat-001 → chạy `bash init.sh` → dán output vào `evidence` của feat-001 → chuyển feat-002.
- **Blockers**: none.
- **Evidence**: (chưa có — chạy `bash init.sh` và dán output)

## Cách dùng file này
Mỗi phiên ghi một mục `### Phiên N` gồm: Done / In-progress / Next / Blockers / Evidence (output lệnh verify thật).
