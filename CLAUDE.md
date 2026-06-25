# CLAUDE.md

**Đọc `AGENTS.md` — đó là nguồn sự thật (system of record).** File này dành riêng cho Claude Code; `AGENTS.md` dùng chung đa-model (Codex/Cursor/agent khác). Đừng để hai file mâu thuẫn: mọi quy tắc, lệnh, định nghĩa done đều nằm trong `AGENTS.md`.

## Bất biến riêng cho Claude Code
- Trước khi làm: đọc `AGENTS.md` (mục 3, 4, 6, 7), `.claude/feature_list.json`, `progress.md`.
- Chỉ 1 feature `in-progress` tại một thời điểm; tôn trọng DAG dependencies.
- Luôn chạy lệnh verify thật và dán output vào `evidence` trước khi tuyên bố done — KHÔNG suy đoán kết quả.
- Dùng đường dẫn tuyệt đối khi thao tác file. Không commit `.env`.
- Kết thúc phiên: cập nhật `progress.md` + `session-handoff.md`, để clean state cho `bash init.sh`.

> Mẹo team: giữ AGENTS.md là nguồn duy nhất; có thể thay file này bằng symlink `CLAUDE.md -> AGENTS.md` để 1 harness chạy nhiều model.
