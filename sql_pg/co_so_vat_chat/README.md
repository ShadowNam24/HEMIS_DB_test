# HEMIS Data Warehouse - Module Cơ sở vật chất

Module quản lý thông tin về cơ sở vật chất trong hệ thống HEMIS Data Warehouse (Phiên bản PostgreSQL).

> [!IMPORTANT]
> **Yêu cầu tiên quyết:** Trước khi cài đặt module này, cần phải khởi tạo module sau:
>
> 1. [Danh mục](../danh_muc): Cung cấp hệ thống bảng danh mục dùng chung.

## Thống kê tài nguyên

| Loại tài nguyên               | Số lượng | Tài liệu chi tiết                               |
| :---------------------------- | :------: | :---------------------------------------------- |
| **Bảng dữ liệu (Tables)**     |    9     | [TABLES.md](docs/TABLES.md)                     |
| **Hàm nạp dữ liệu (Import)**  |    9     | [FUNCTIONS_IMPORT.md](docs/FUNCTIONS_IMPORT.md) |
| **Hàm cập nhật (Update)**     |    9     | [FUNCTIONS_UPDATE.md](docs/FUNCTIONS_UPDATE.md) |
| **Hàm xóa (Delete)**          |    9     | [FUNCTIONS_DELETE.md](docs/FUNCTIONS_DELETE.md) |
| **Giao diện dữ liệu (Views)** |    9     | [VIEWS.md](docs/VIEWS.md)                       |
| **Tổng cộng**                 |  **45**  |                                                 |

## Hướng dẫn cài đặt

Để cài đặt module Cơ sở vật chất vào cơ sở dữ liệu PostgreSQL, sử dụng lệnh `psql` từ thư mục gốc của dự án:

```powershell
# Thiết lập biến môi trường và chạy script khởi tạo
$env:PGPASSWORD='your_password'; $env:PGCLIENTENCODING='UTF8'
psql -h localhost -U postgres -d warehouse -f sql_pg/co_so_vat_chat/init_co_so_vat_chat.sql
```

## Cấu trúc thư mục

```text
co_so_vat_chat/
├── docs/                       # Tài liệu chi tiết
│   ├── TABLES.md               # Định nghĩa các bảng
│   ├── FUNCTIONS_IMPORT.md     # Tài liệu hàm Import
│   ├── FUNCTIONS_UPDATE.md     # Tài liệu hàm Update
│   ├── FUNCTIONS_DELETE.md     # Tài liệu hàm Delete
│   └── VIEWS.md                # Tài liệu các Views
├── tables/                     # Script tạo 9 bảng chính
├── functions/                  # Script tạo các hàm xử lý
│   ├── import/                 # 9 FN_Import_*
│   ├── update/                 # 9 FN_Update_*
│   └── delete/                 # 9 FN_Delete_*
├── views/                      # Script tạo 9 Views
├── init_co_so_vat_chat.sql     # Script tổng hợp khởi tạo module
└── README.md                   # Tài liệu tổng quan module
```

## Danh sách các bảng quản lý

|  #  | Bảng                            |  Sheet  | Mô tả                                    |
| :-: | :------------------------------ | :-----: | :--------------------------------------- |
|  1  | `DatDai`                        | DATDAI  | Cơ sở vật chất và trang thiết bị đất đai |
|  2  | `ToaNha`                        | TOANHA  | Danh sách tòa nhà                        |
|  3  | `PhongHocGiangDuongHoiTruong`   | PHGDHT  | Phòng học, giảng đường, hội trường       |
|  4  | `KyTucXa`                       |   KTX   | Kí túc xá                                |
|  5  | `CongTrinhCoSoVatChat`          |   CTK   | Công trình cơ sở vật chất                |
|  6  | `PhongThiNghiem`                |   PTN   | Phòng thí nghiệm                         |
|  7  | `PhongXuongThucHanh`            |   XTH   | Phòng/Xưởng thực hành                    |
|  8  | `ThietBiPhongThiNghiemThucHanh` | TBIPTN  | Thiết bị phòng thí nghiệm/thực hành trên 500 triệu đồng |
|  9  | `ThuVienTrungTamHocLieu`        | THUVIEN | Thư viện trung tâm học liệu              |

## Tài liệu kỹ thuật chi tiết

- [Thiết kế cơ sở dữ liệu (Tables)](docs/TABLES.md): Chi tiết cấu trúc, kiểu dữ liệu và ràng buộc của 9 bảng.
- [Hàm Import dữ liệu](docs/FUNCTIONS_IMPORT.md): Hướng dẫn sử dụng các hàm nạp dữ liệu.
- [Hàm Update dữ liệu](docs/FUNCTIONS_UPDATE.md): Hướng dẫn cập nhật thông tin cho từng bản ghi theo ID.
- [Hàm Delete dữ liệu](docs/FUNCTIONS_DELETE.md): Quy trình xóa dữ liệu và Cascade.
- [Hệ thống Views](docs/VIEWS.md): Danh sách các Views phục vụ báo cáo và tích hợp.

---

_Cập nhật lần cuối: 19/01/2026_