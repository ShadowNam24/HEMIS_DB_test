# HEMIS Data Warehouse - Module Chương trình đào tạo

Module quản lý thông tin chương trình đào tạo trong hệ thống HEMIS Data Warehouse (Phiên bản PostgreSQL).

> [!IMPORTANT]
> **Yêu cầu tiên quyết:** Trước khi cài đặt module này, cần phải khởi tạo module sau:
> 1. [Danh mục](../danh_muc): Cung cấp hệ thống bảng danh mục dùng chung.

## Thống kê tài nguyên

| Loại tài nguyên | Số lượng | Tài liệu chi tiết |
|:---|:---:|:---|
| **Bảng dữ liệu (Tables)** | 6 | [TABLES.md](docs/TABLES.md) |
| **Hàm nạp dữ liệu (Import)** | 6 | [FUNCTIONS_IMPORT.md](docs/FUNCTIONS_IMPORT.md) |
| **Hàm cập nhật (Update)** | 6 | [FUNCTIONS_UPDATE.md](docs/FUNCTIONS_UPDATE.md) |
| **Hàm xóa (Delete)** | 6 | [FUNCTIONS_DELETE.md](docs/FUNCTIONS_DELETE.md) |
| **Giao diện dữ liệu (Views)** | 6 | [VIEWS.md](docs/VIEWS.md) |
| **Tổng cộng** | **30** | |

## Hướng dẫn cài đặt

Để cài đặt module Chương trình đào tạo vào cơ sở dữ liệu PostgreSQL, sử dụng lệnh `psql` từ thư mục gốc của dự án:

```powershell
# Thiết lập biến môi trường và chạy script khởi tạo
$env:PGPASSWORD='your_password'; $env:PGCLIENTENCODING='UTF8'
psql -h localhost -U postgres -d warehouse -f sql_pg/chuong_trinh_dao_tao/init_chuong_trinh_dao_tao.sql
```

## Cấu trúc thư mục

```text
chuong_trinh_dao_tao/
├── docs/                           # Tài liệu chi tiết
│   ├── TABLES.md                   # Định nghĩa các bảng
│   ├── FUNCTIONS_IMPORT.md         # Tài liệu hàm Import
│   ├── FUNCTIONS_UPDATE.md         # Tài liệu hàm Update
│   ├── FUNCTIONS_DELETE.md         # Tài liệu hàm Delete
│   └── VIEWS.md                    # Tài liệu các Views
├── tables/                         # Script tạo 6 bảng chính
├── functions/                      # Script tạo các hàm xử lý
│   ├── import/                     # 6 FN_Import_*
│   ├── update/                     # 6 FN_Update_*
│   └── delete/                     # 6 FN_Delete_*
├── views/                          # Script tạo 6 Views
├── init_chuong_trinh_dao_tao.sql   # Script tổng hợp khởi tạo module
└── README.md                       # Tài liệu tổng quan module
```

## Danh sách các bảng quản lý

| # | Bảng | Sheet | Mô tả |
|:---:|:---|:---:|:---|
| 1 | `ChuongTrinhDaoTao` | CTDT | Chương trình đào tạo |
| 2 | `NamApDung` | NAD | Danh sách đào tạo năm áp dụng |
| 3 | `QuyetDinhCapPhep` | CPCT | Quyết định cấp phép chương trình chỉ dùng cho chương trình nước ngoài |
| 4 | `ThongTinKiemDinh_CTDT` | TTKD | Thông tin kiểm định của chương trình |
| 5 | `GiaHan` | GH | Danh sách gia hạn chương trình đào tạo |
| 6 | `NgonNguGiangDay` | NN | Danh sách ngôn ngữ giảng dạy |

## Tài liệu kỹ thuật chi tiết

*   [Thiết kế cơ sở dữ liệu (Tables)](docs/TABLES.md): Chi tiết cấu trúc, kiểu dữ liệu và ràng buộc của 6 bảng.
*   [Hàm Import dữ liệu](docs/FUNCTIONS_IMPORT.md): Hướng dẫn sử dụng các hàm nạp dữ liệu.
*   [Hàm Update dữ liệu](docs/FUNCTIONS_UPDATE.md): Hướng dẫn cập nhật thông tin cho từng bản ghi theo ID.
*   [Hàm Delete dữ liệu](docs/FUNCTIONS_DELETE.md): Quy trình xóa dữ liệu và Cascade.
*   [Hệ thống Views](docs/VIEWS.md): Danh sách các Views phục vụ báo cáo và tích hợp.

---
*Cập nhật lần cuối: 19/01/2026*