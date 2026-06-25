# Sản phẩm — Trang quản lý nhân viên

## Mục tiêu
Cho phép admin của công ty quản lý danh sách nhân viên theo phòng ban: xem, thêm, sửa, xóa. Truy cập ghi cần đăng nhập admin.

> 🎨 **Giao diện mục tiêu:** xem prototype HTML/CSS ở `docs/prototype/` (mở `index.html`). Đó là nguồn sự thật về UI — frontend `apps/web` phải dựng cho nhìn tương đương.

## Người dùng
- **Admin**: đăng nhập, toàn quyền CRUD nhân viên & phòng ban.
- **Khách nội bộ (xem)**: có thể xem danh sách (route đọc không bắt buộc JWT trong phạm vi học tập).

## Use case chính
1. **Đăng nhập admin** — nhập tài khoản → nhận JWT → mở khóa thao tác ghi.
2. **Xem danh sách nhân viên** — bảng hiển thị họ tên, email, chức vụ, phòng ban, ngày vào làm, lương.
3. **Thêm nhân viên** — form nhập đủ trường, validate, lưu, hiển thị lại trong danh sách.
4. **Sửa nhân viên** — mở form điền sẵn, cập nhật, lưu.
5. **Xóa nhân viên** — xác nhận rồi xóa khỏi danh sách.
6. **Gán phòng ban** — mỗi nhân viên thuộc đúng một phòng ban (chọn từ danh sách phòng ban).

## Trường dữ liệu nhân viên (NhanVien)
| Trường | Kiểu | Ràng buộc |
|---|---|---|
| `ho_ten` | string | bắt buộc, không rỗng |
| `email` | string | bắt buộc, định dạng email, **unique** |
| `chuc_vu` | string | bắt buộc (ví dụ: Nhân viên, Trưởng nhóm) |
| `phong_ban` | quan hệ → PhongBan | bắt buộc, ManyToOne (lưu `phong_ban_id`) |
| `ngay_vao_lam` | date | bắt buộc, không ở tương lai |
| `luong` | decimal | bắt buộc, > 0 |

## Trường dữ liệu phòng ban (PhongBan)
| Trường | Kiểu | Ràng buộc |
|---|---|---|
| `ten` | string | bắt buộc, unique (ví dụ: Kế toán, Kỹ thuật) |

## Quy tắc nghiệp vụ
- Email nhân viên là duy nhất toàn hệ thống.
- Không xóa phòng ban nếu còn nhân viên trực thuộc (kiểm tra ở service).
- Lương lưu dạng decimal, hiển thị định dạng tiền tệ VND ở frontend.

## Định nghĩa hoàn tất sản phẩm (cho feat-008 E2E)
Đăng nhập admin → tạo nhân viên qua form → nhân viên xuất hiện trong danh sách với đúng phòng ban. Có bằng chứng (log/ảnh/test pass).
