# Session Handoff — Quản lý nhân viên

> Điền cuối mỗi phiên để phiên sau (người hoặc agent) khởi động lại được ngay bằng `bash init.sh`. Để lại clean state.

## Khởi động lại nhanh
```bash
nvm use
cp -n .env.example .env
bash init.sh
```
Đọc `AGENTS.md` (nguồn sự thật) → `.claude/feature_list.json` → `progress.md`.

## Bàn giao phiên gần nhất
- **Ngày**: 2026-06-24
- **Feature đang active**: `feat-001` Project setup (`in-progress`)
- **Việc đã hoàn tất phiên này**: dựng bộ harness đầy đủ (Hướng dẫn / Công cụ / Môi trường / Trạng thái / Phản hồi / Vòng đời).
- **Việc đang dở**: tạo `package.json` cho `apps/api` + `apps/web`, cài deps, xác minh `bash init.sh` xanh từ checkout sạch.
- **Việc tiếp theo (đề xuất)**: hoàn tất feat-001 → chạy `bash init.sh` → dán evidence → chuyển `feat-002` (Kết nối DB + TypeORM).
- **Blockers**: none.
- **Trạng thái verify cuối**: chưa chạy (apps chưa có package.json). Mong đợi sau feat-001: tất cả lệnh ở AGENTS.md mục 6 xanh.
- **Clean state?**: harness đã commit; không có thay đổi chưa lưu ngoài các file feature đang làm.

## Checklist trước khi rời phiên
- [ ] `feature_list.json` phản ánh đúng status thật (1 feature in-progress hoặc 0).
- [ ] `evidence` của feature vừa done có output lệnh verify thật.
- [ ] `progress.md` có mục phiên mới.
- [ ] Không còn thay đổi rác; `bash init.sh` chạy lại được.
- [ ] `.env` KHÔNG bị commit.
