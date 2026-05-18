# Hướng dẫn đọc tài liệu kỹ thuật

Tài liệu này hướng dẫn cách điều hướng và tra cứu thông tin trong hệ thống tài liệu kỹ thuật của các module.

---

## Sơ đồ điều hướng tài liệu

Từ trang chính [sql_pg/README.md](README.md), bạn có thể truy cập vào từng module. Mỗi module có cấu trúc tài liệu như sau:

```
[Module README.md]
    │
    ├── docs/TABLES.md              -> Chi tiết thiết kế các bảng
    │
    ├── docs/FUNCTIONS_IMPORT.md    -> Hướng dẫn các hàm nạp dữ liệu
    │
    ├── docs/FUNCTIONS_UPDATE.md    -> Hướng dẫn các hàm cập nhật
    │
    ├── docs/FUNCTIONS_DELETE.md    -> Hướng dẫn các hàm xóa
    │
    └── docs/VIEWS.md               -> Tài liệu các View hiển thị
```

---

## Bạn muốn tìm gì?

### 1. Xem tổng quan một Module
**Bấm vào:** Tên module trong bảng "Modules nghiệp vụ" tại [sql_pg/README.md](README.md).
**Ví dụ:** Bấm vào "Người học" -> Dẫn đến [nguoi_hoc/README.md](nguoi_hoc/README.md).

### 2. Xem thiết kế bảng (tên cột, kiểu dữ liệu, ràng buộc, tham chiếu)
**Bấm vào:** Link "TABLES.md" trong phần "Thống kê tài nguyên" của README module.
**Ví dụ:** [nguoi_hoc/docs/TABLES.md](nguoi_hoc/docs/TABLES.md).

### 3. Tra cứu cách nạp dữ liệu (Import)
**Bấm vào:** Link "FUNCTIONS_IMPORT.md" trong README module.
**Ví dụ:** [nguoi_hoc/docs/FUNCTIONS_IMPORT.md](nguoi_hoc/docs/FUNCTIONS_IMPORT.md).

### 4. Tra cứu cách cập nhật dữ liệu (Update)
**Bấm vào:** Link "FUNCTIONS_UPDATE.md" trong README module.
**Ví dụ:** [nguoi_hoc/docs/FUNCTIONS_UPDATE.md](nguoi_hoc/docs/FUNCTIONS_UPDATE.md).

### 5. Tra cứu cách xóa dữ liệu (Delete)
**Bấm vào:** Link "FUNCTIONS_DELETE.md" trong README module.
**Ví dụ:** [nguoi_hoc/docs/FUNCTIONS_DELETE.md](nguoi_hoc/docs/FUNCTIONS_DELETE.md).

### 6. Xem mapping giữa View và Sheet Excel
**Bấm vào:** Link "VIEWS.md" trong README module.
**Ví dụ:** [nguoi_hoc/docs/VIEWS.md](nguoi_hoc/docs/VIEWS.md).

### 7. Tra cứu bảng Danh mục (mã loại, mã cấp,...)
**Bấm vào:** Cột "Tham chiếu" trong bảng tham số của các file TABLES.md, FUNCTIONS_*.md.
**Ví dụ:** Khi thấy `DM_GioiTinh(Ma)` -> Bấm vào link để xem danh sách mã giới tính.

---

## Ví dụ thực tế

**Câu hỏi:** Tôi muốn biết hàm nạp dữ liệu Sinh viên cần những tham số gì?

**Các bước:**
1. Vào [sql_pg/README.md](README.md) -> Bấm vào "Người học"
2. Trong [nguoi_hoc/README.md](nguoi_hoc/README.md) -> Bấm vào "FUNCTIONS_IMPORT.md"
3. Trong [FUNCTIONS_IMPORT.md](nguoi_hoc/docs/FUNCTIONS_IMPORT.md) -> Tìm mục "FN_Import_HocTapSinhVien"
4. Xem bảng "Tham số" để biết các trường cần truyền vào

---

## Quy ước đọc tài liệu Function (FUNCTIONS_*.md)

Trong các file FUNCTIONS_*.md, mỗi tham số có các thông tin sau:

| Cột | Ý nghĩa |
|:----|:--------|
| **Tham số** | Tên tham số trong hàm SQL (bắt đầu bằng `p_`) |
| **Kiểu** | Kiểu dữ liệu PostgreSQL |
| **Bắt buộc** | "Có" = phải nhập, "Không" = có thể để trống |
| **Tham chiếu** | Link đến bảng danh mục (nếu là mã danh mục) |
| **Mô tả** | Giải thích ý nghĩa của tham số |

## Quy ước đọc bảng Cấu trúc (TABLES.md)

Trong file TABLES.md, mỗi cột của bảng có các thông tin sau:

| Cột | Ý nghĩa |
|:----|:--------|
| **Cột** | Tên cột trong bảng SQL |
| **Kiểu** | Kiểu dữ liệu PostgreSQL (VARCHAR, INT, DATE,...) |
| **Ràng buộc** | Các ràng buộc: **PK** = Primary Key, **NOT NULL** = bắt buộc, **UNIQUE** = không trùng lặp |
| **Tham chiếu** | Link đến bảng danh mục (nếu là khóa ngoại) |
| **Mô tả** | Giải thích ý nghĩa của cột |

---