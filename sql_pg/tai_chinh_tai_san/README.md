# HEMIS Data Warehouse - Module Tài chính Tài sản

Module quản lý thông tin tài chính và tài sản trong hệ thống HEMIS Data Warehouse (Phiên bản PostgreSQL).

> [!IMPORTANT]
> **Yêu cầu tiền quyết:** Trước khi cài đặt module này, cần phải khởi tạo các module sau theo thứ tự:
>
> 1. [Danh mục](../danh_muc): Cung cấp hệ thống bảng danh mục dùng chung.

## Thống kê tài nguyên

| Loại tài nguyên | Số lượng | Tài liệu chi tiết |
|:---|:---:|:---|
| **Bảng dữ liệu (Tables)** | 7 | [TABLES.md](docs/TABLES.md) |
| **Hàm nạp dữ liệu (Import)** | 7 | [FUNCTIONS_IMPORT.md](docs/FUNCTIONS_IMPORT.md) |
| **Hàm cập nhật (Update)** | 7 | [FUNCTIONS_UPDATE.md](docs/FUNCTIONS_UPDATE.md) |
| **Hàm xóa (Delete)** | 7 | [FUNCTIONS_DELETE.md](docs/FUNCTIONS_DELETE.md) |
| **Giao diện dữ liệu (Views)** | 7 | [VIEWS.md](docs/VIEWS.md) |
| **Tổng cộng** | **35** | |

## Hướng dẫn cài đặt

Để cài đặt module Tài chính Tài sản vào cơ sở dữ liệu PostgreSQL, sử dụng lệnh `psql` từ thư mục gốc của dự án:

```powershell
# Thiết lập biến môi trường và chạy script khởi tạo
$env:PGPASSWORD='your_password'; $env:PGCLIENTENCODING='UTF8'
psql -h localhost -U postgres -d warehouse -f sql_pg/tai_chinh_tai_san/init_tai_chinh_tai_san.sql
```

## Cấu trúc thư mục

```text
tai_chinh_tai_san/
├── docs/                       # Tài liệu chi tiết
│   ├── TABLES.md               # Định nghĩa các bảng
│   ├── FUNCTIONS_IMPORT.md     # Tài liệu hàm Import
│   ├── FUNCTIONS_UPDATE.md     # Tài liệu hàm Update
│   ├── FUNCTIONS_DELETE.md     # Tài liệu hàm Delete
│   └── VIEWS.md                # Tài liệu các Views
├── tables/                     # Script tạo 7 bảng chính
├── functions/                  # Script tạo các hàm xử lý
│   ├── import/                 # 7 FN_Import_*
│   ├── update/                 # 7 FN_Update_*
│   └── delete/                 # 7 FN_Delete_*
├── views/                      # Script tạo 7 Views
├── init_tai_chinh_tai_san.sql  # Script tổng hợp khởi tạo module
└── README.md                   # Tài liệu tổng quan module
```

## Danh sách các bảng quản lý

| # | Bảng | Sheet | Mô tả |
|:---:|:---|:---|:---|
| 1 | `TaiSanDonVi` | TSDV | Tài sản đơn vị |
| 2 | `ChiTietTaiSanDonVi` | CTTSDV | Chi tiết tài sản đơn vị |
| 3 | `LoaiThuChi` | LTHC | Loại thu chi |
| 4 | `ChiTietThuChi` | CTTHUCHI | Chi tiết khoản thu chi |
| 5 | `HoatDongTaiChinh` | HDTC | Hoạt động tài chính |
| 6 | `KhoanNopNganSach` | KNNS | Khoản nộp ngân sách |
| 7 | `KhoanTrichLapQuy` | KCL | Khoản trích lập quỹ |

## Tài liệu kỹ thuật chi tiết

* [Thiết kế cơ sở dữ liệu (Tables)](docs/TABLES.md): Chi tiết cấu trúc, kiểu dữ liệu và ràng buộc của 7 bảng.
* [Hàm Import dữ liệu](docs/FUNCTIONS_IMPORT.md): Hướng dẫn sử dụng các hàm nạp dữ liệu.
* [Hàm Update dữ liệu](docs/FUNCTIONS_UPDATE.md): Hướng dẫn cập nhật thông tin cho từng bản ghi theo ID.
* [Hàm Delete dữ liệu](docs/FUNCTIONS_DELETE.md): Quy trình xóa dữ liệu và Cascade.
* [Hệ thống Views](docs/VIEWS.md): Danh sách các Views phục vụ báo cáo và tích hợp.

---
*Cập nhật lần cuối: 15/01/2026*
