# HEMIS Data Warehouse - Module Văn bằng chứng chỉ

Module quản lý thông tin văn bằng, chứng chỉ của người học trong hệ thống HEMIS Data Warehouse (Phiên bản PostgreSQL).

> [!IMPORTANT]
> **Yêu cầu tiên quyết:** Trước khi cài đặt module này, cần phải khởi tạo các module sau theo thứ tự:
> 1. [Danh mục](../danh_muc): Cung cấp hệ thống bảng danh mục dùng chung.
> 2. [Chương trình đào tạo](../chuong_trinh_dao_tao): Cung cấp thông tin về các chương trình đào tạo.

## Thống kê tài nguyên

| Loại tài nguyên | Số lượng | Tài liệu chi tiết |
|:---|:---:|:---|
| **Bảng dữ liệu (Tables)** | 1 | [TABLES.md](docs/TABLES.md) |
| **Hàm nạp dữ liệu (Import)** | 1 | [FUNCTIONS_IMPORT.md](docs/FUNCTIONS_IMPORT.md) |
| **Hàm cập nhật (Update)** | 1 | [FUNCTIONS_UPDATE.md](docs/FUNCTIONS_UPDATE.md) |
| **Hàm xóa (Delete)** | 1 | [FUNCTIONS_DELETE.md](docs/FUNCTIONS_DELETE.md) |
| **Giao diện dữ liệu (Views)** | 1 | [VIEWS.md](docs/VIEWS.md) |
| **Tổng cộng** | **5** | |

## Hướng dẫn cài đặt

Để cài đặt module Văn bằng chứng chỉ vào cơ sở dữ liệu PostgreSQL, sử dụng lệnh `psql` từ thư mục gốc của dự án:

```powershell
# Thiết lập biến môi trường và chạy script khởi tạo
$env:PGPASSWORD='your_password'; $env:PGCLIENTENCODING='UTF8'
psql -h localhost -U postgres -d warehouse -f sql_pg/van_bang_chung_chi/init_van_bang_chung_chi.sql
```

## Cấu trúc thư mục

```text
van_bang_chung_chi/
├── docs/                               # Tài liệu chi tiết
│   ├── TABLES.md                       # Định nghĩa các bảng
│   ├── FUNCTIONS_IMPORT.md             # Tài liệu hàm Import
│   ├── FUNCTIONS_UPDATE.md             # Tài liệu hàm Update
│   ├── FUNCTIONS_DELETE.md             # Tài liệu hàm Delete
│   └── VIEWS.md                        # Tài liệu các Views
├── tables/                             # Script tạo 1 bảng chính
├── functions/                          # Script tạo các hàm xử lý
│   ├── import/                         # 1 FN_Import_*
│   ├── update/                         # 1 FN_Update_*
│   └── delete/                         # 1 FN_Delete_*
├── views/                              # Script tạo 1 View
├── init_van_bang_chung_chi.sql         # Script tổng hợp khởi tạo module
└── README.md                           # Tài liệu tổng quan module
```

## Danh sách các bảng quản lý

| # | Bảng | Sheet | Mô tả |
|:---:|:---|:---:|:---|
| 1 | `VanBang` | VanBang | Danh sách văn bằng, chứng chỉ |

## Tài liệu kỹ thuật chi tiết

*   [Thiết kế cơ sở dữ liệu (Tables)](docs/TABLES.md): Chi tiết cấu trúc, kiểu dữ liệu và ràng buộc của 1 bảng.
*   [Hàm Import dữ liệu](docs/FUNCTIONS_IMPORT.md): Hướng dẫn sử dụng các hàm nạp dữ liệu.
*   [Hàm Update dữ liệu](docs/FUNCTIONS_UPDATE.md): Hướng dẫn cập nhật thông tin cho từng bản ghi theo ID.
*   [Hàm Delete dữ liệu](docs/FUNCTIONS_DELETE.md): Quy trình xóa dữ liệu và Cascade.
*   [Hệ thống Views](docs/VIEWS.md): Danh sách các Views phục vụ báo cáo và tích hợp.

---
*Cập nhật lần cuối: 19/01/2026*
