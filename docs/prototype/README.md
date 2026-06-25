# Prototype giao diện — nguồn sự thật về UI cho `apps/web`

Bản dựng **HTML/CSS tĩnh** mô tả giao diện mục tiêu. Đây là **design spec** mà frontend (React + Vite)
phải bám sát — không tự "chế" UI tối giản/xấu. Mở `index.html` để xem toàn bộ.

## Các trang
| File | Trang | Nội dung |
|---|---|---|
| `login.html` | Đăng nhập | split brand + form, validate cơ bản |
| `register.html` | Đăng ký admin | form tạo tài khoản |
| `dashboard.html` | Tổng quan | stat cards + nhân viên mới + phân bố phòng ban |
| `employees.html` | Nhân viên | bảng CRUD + modal Thêm/Sửa + xác nhận Xóa |
| `departments.html` | Phòng ban | bảng phòng ban + modal Thêm/Sửa/Xóa |
| `styles.css` | Design system | tokens màu/spacing/radius/shadow + components |
| `app.js` | Demo JS | mở/đóng modal, format VND, toast (chỉ cho prototype tĩnh) |

## Yêu cầu khi hiện thực hóa thành `apps/web`
- **Dùng lại design tokens** trong `styles.css` (màu primary `#4f46e5`, radius, shadow, spacing) — có thể chuyển thành CSS variables / theme.
- **Giữ layout app-shell**: sidebar trái (logo + nav Tổng quan / Nhân viên / Phòng ban + user) và topbar (tiêu đề + nút hành động).
- **Bảng nhân viên**: avatar chữ cái + tên/email, badge phòng ban, lương định dạng VND (`12.000.000 ₫`), cột thao tác Sửa/Xóa.
- **Thêm/Sửa**: dùng **modal** với đủ trường theo `docs/PRODUCT.md` (ho_ten, email, chuc_vu, phong_ban, ngay_vao_lam, luong) + validate.
- **Auth**: trang đăng nhập/đăng ký theo layout split ở prototype.
- Trạng thái rỗng, lỗi, loading nên tái dùng `.alert`, `.badge`, `.btn` đã định nghĩa.

> Mục tiêu nghiệm thu UI: trang chạy thật của `apps/web` nhìn **tương đương** các ảnh trong prototype này
> (bố cục, khoảng cách, màu, component) — không phải HTML thô không style.
