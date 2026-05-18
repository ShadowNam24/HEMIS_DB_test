# HEMIS Data Warehouse - Module Người học

Module quản lý thông tin người học trong hệ thống HEMIS Data Warehouse (Phiên bản PostgreSQL).

> [!IMPORTANT]
> **Yêu cầu tiên quyết:** Trước khi cài đặt module này, cần phải khởi tạo các module sau theo thứ tự:
> 1. [Danh mục](../danh_muc): Cung cấp hệ thống bảng danh mục dùng chung.
> 2. [Chương trình đào tạo](../chuong_trinh_dao_tao): Cung cấp thông tin về các chương trình đào tạo.
> 3. [Cán bộ](../can_bo): Cung cấp thông tin cán bộ (dùng tham chiếu cho người hướng dẫn luận văn/luận án).

## Thống kê tài nguyên

| Loại tài nguyên | Số lượng | Tài liệu chi tiết |
|:---|:---:|:---|
| **Bảng dữ liệu (Tables)** | 11 | [TABLES.md](docs/TABLES.md) |
| **Hàm nạp dữ liệu (Import)** | 11 | [FUNCTIONS_IMPORT.md](docs/FUNCTIONS_IMPORT.md) |
| **Hàm cập nhật (Update)** | 11 | [FUNCTIONS_UPDATE.md](docs/FUNCTIONS_UPDATE.md) |
| **Hàm xóa (Delete)** | 11 | [FUNCTIONS_DELETE.md](docs/FUNCTIONS_DELETE.md) |
| **Giao diện dữ liệu (Views)** | 11 | [VIEWS.md](docs/VIEWS.md) |
| **Tổng cộng** | **55** | |

## Hướng dẫn cài đặt

Để cài đặt module Người học vào cơ sở dữ liệu PostgreSQL, sử dụng lệnh `psql` từ thư mục gốc của dự án:

```powershell
# Thiết lập biến môi trường và chạy script khởi tạo
$env:PGPASSWORD='your_password'; $env:PGCLIENTENCODING='UTF8'
psql -h localhost -U postgres -d warehouse -f sql_pg/nguoi_hoc/init_nguoi_hoc.sql
```

## Cấu trúc thư mục

```text
nguoi_hoc/
├── docs/                       # Tài liệu chi tiết
│   ├── TABLES.md               # Định nghĩa các bảng
│   ├── FUNCTIONS_IMPORT.md     # Tài liệu hàm Import
│   ├── FUNCTIONS_UPDATE.md     # Tài liệu hàm Update
│   ├── FUNCTIONS_DELETE.md     # Tài liệu hàm Delete
│   └── VIEWS.md                # Tài liệu các Views
├── tables/                     # Script tạo 11 bảng chính
├── functions/                  # Script tạo các hàm xử lý
│   ├── import/                 # 11 FN_Import_*
│   ├── update/                 # 11 FN_Update_*
│   └── delete/                 # 11 FN_Delete_*
├── views/                      # Script tạo 11 Views
├── init_nguoi_hoc.sql          # Script tổng hợp khởi tạo module
└── README.md                   # Tài liệu tổng quan module
```

## Danh sách các bảng quản lý

| # | Bảng | Sheet | Mô tả |
|:---:|:---|:---:|:---|
| 1 | `NguoiHoc` | TT | Thông tin chung học viên |
| 2 | `HocTapSinhVien` | HT_SV | Thông tin học tập sinh viên (Đại học) |
| 3 | `HocTapHocVien` | HT_HV | Thông tin học tập học viên (Cao học) |
| 4 | `HocTapNghienCuuSinh` | HT_NCS | Thông tin học tập nghiên cứu sinh (Tiến sĩ) |
| 5 | `GiaoDucTheChat` | GDTC | Thông tin người học giáo dục thể chất |
| 6 | `ViPham` | VP | Thông tin học vi phạm |
| 7 | `HocBong` | HP | Thông tin học bổng |
| 8 | `ViecLamSauTotNghiep` | VL | Thông tin việc làm sau tốt nghiệp |
| 9 | `KhenThuong` | KT | Danh hiệu thi đua, giải thưởng, khen thưởng người học |
| 10 | `KyLuat` | KL | Kỷ luật người học |
| 11 | `VayTinDung` | VTD | Người học vay tín dụng |

## Tài liệu kỹ thuật chi tiết

*   [Thiết kế cơ sở dữ liệu (Tables)](docs/TABLES.md): Chi tiết cấu trúc, kiểu dữ liệu và ràng buộc của 11 bảng.
*   [Hàm Import dữ liệu](docs/FUNCTIONS_IMPORT.md): Hướng dẫn sử dụng các hàm nạp dữ liệu.
*   [Hàm Update dữ liệu](docs/FUNCTIONS_UPDATE.md): Hướng dẫn cập nhật thông tin cho từng bản ghi theo ID.
*   [Hàm Delete dữ liệu](docs/FUNCTIONS_DELETE.md): Quy trình xóa dữ liệu và Cascade.
*   [Hệ thống Views](docs/VIEWS.md): Danh sách các Views phục vụ báo cáo và tích hợp.

---
*Cập nhật lần cuối: 19/01/2026*
