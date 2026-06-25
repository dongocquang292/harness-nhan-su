# Kiến trúc — Quản lý nhân viên

## Tổng quan monorepo (npm workspaces)
```
quan-ly-nhan-su/
├── package.json            # gốc, workspaces ["apps/*"], scripts điều phối
├── docker-compose.yml      # MySQL 8 (service db)
├── .nvmrc                  # 20
├── .env.example            # biến DB + JWT
├── init.sh                 # cài + verify toàn bộ
├── .claude/feature_list.json
├── apps/
│   ├── api/                # NestJS 10 + TypeORM + MySQL (Jest)
│   │   ├── src/
│   │   │   ├── main.ts
│   │   │   ├── data-source.ts       # TypeORM DataSource (đọc env)
│   │   │   ├── phong-ban/           # module PhongBan (entity)
│   │   │   ├── nhan-vien/           # module NhanVien (controller/service/dto/entity)
│   │   │   ├── auth/                # JWT auth + guard
│   │   │   └── migrations/          # << vị trí migrations TypeORM
│   │   └── package.json
│   └── web/                # React 18 + Vite + TS (Vitest)
│       ├── src/
│       │   ├── main.tsx
│       │   ├── api/                 # client gọi REST
│       │   └── pages/               # danh sách + form nhân viên
│       └── package.json
└── docs/
```

## Các tầng (apps/api)
- **Controller** (HTTP): nhận request REST, validate qua DTO (class-validator).
- **Service**: nghiệp vụ, gọi repository TypeORM.
- **Entity / Repository**: ánh xạ bảng MySQL.
- **Auth**: JWT — login admin phát token; `JwtAuthGuard` bảo vệ route ghi.
- **Migrations**: `apps/api/src/migrations`, chạy bằng TypeORM CLI qua `npm run migration:run` ở gốc.

## Giao diện (apps/web)
UI bám sát prototype tĩnh `docs/prototype/` (nguồn sự thật về giao diện): layout app-shell **sidebar + topbar**, bảng nhân viên (avatar chữ cái, badge phòng ban, lương VND), **modal** Thêm/Sửa, trang đăng nhập/đăng ký theo layout split. Dùng lại design tokens trong `docs/prototype/styles.css` (màu primary `#4f46e5`, radius, shadow, spacing). Không xuất HTML thô không style.

## Giao tiếp (HTTP, không IPC)
Web (Vite, cổng dev mặc định 5173) gọi API NestJS qua REST/JSON. Đường dẫn ví dụ:
```
POST   /auth/login          -> { token }
GET    /nhan-vien           -> danh sách
POST   /nhan-vien           -> tạo (cần JWT)
GET    /nhan-vien/:id
PATCH  /nhan-vien/:id        -> sửa (cần JWT)
DELETE /nhan-vien/:id        -> xóa (cần JWT)
```

## Mô hình dữ liệu — quan hệ NhanVien ↔ PhongBan
```
PhongBan (phong_ban)          NhanVien (nhan_vien)
┌────────────────┐            ┌──────────────────────────┐
│ id (PK)        │ 1        * │ id (PK)                  │
│ ten            │◄───────────│ ho_ten                   │
│                │            │ email (unique)           │
└────────────────┘            │ chuc_vu                  │
                              │ phong_ban_id (FK -> PhongBan.id) │
                              │ ngay_vao_lam (date)      │
                              │ luong (decimal)          │
                              └──────────────────────────┘
```
Quan hệ: `NhanVien` **ManyToOne** `PhongBan` (nhiều nhân viên thuộc một phòng ban). Khóa ngoại `phong_ban_id` tạo trong migration của feat-004.

## Cấu hình kết nối DB
TypeORM `DataSource` đọc từ env (`apps/api/src/data-source.ts`): `DB_HOST`, `DB_PORT`, `DB_USER`, `DB_PASS`, `DB_NAME`. Khớp với `docker-compose.yml` và `.env.example` (db=`hr`, user=`hr`, pass=`hr_pass`, port=`3306`).
