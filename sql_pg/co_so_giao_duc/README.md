# HEMIS Data Warehouse - Module Cơ sở giáo dục

Module quản lý thông tin về cơ sở giáo dục trong hệ thống HEMIS Data Warehouse (Phiên bản PostgreSQL), bao gồm cơ cấu tổ chức, đội ngũ cán bộ chủ chốt, văn bản pháp lý, và các thông tin liên quan khác.

> [!IMPORTANT]
> **Yêu cầu tiên quyết:** Trước khi cài đặt module này, cần phải khởi tạo các module sau theo thứ tự:
> 1. [Danh mục](../danh_muc): Cung cấp hệ thống bảng danh mục dùng chung.
> 2. [Cán bộ](../can_bo): Cung cấp thông tin cán bộ (dùng tham chiếu cho Ban giám hiệu, Hội đồng trường, ...).

## Thống kê tài nguyên

| Loại tài nguyên | Số lượng | Tài liệu chi tiết |
|:---|:---:|:---|
| **Bảng dữ liệu (Tables)** | 13 | [TABLES.md](docs/TABLES.md) |
| **Hàm nạp dữ liệu (Import)** | 13 | [FUNCTIONS_IMPORT.md](docs/FUNCTIONS_IMPORT.md) |
| **Hàm cập nhật (Update)** | 13 | [FUNCTIONS_UPDATE.md](docs/FUNCTIONS_UPDATE.md) |
| **Hàm xóa (Delete)** | 13 | [FUNCTIONS_DELETE.md](docs/FUNCTIONS_DELETE.md) |
| **Giao diện dữ liệu (Views)** | 13 | [VIEWS.md](docs/VIEWS.md) |
| **Tổng cộng** | **65** | |

## Hướng dẫn cài đặt

Để cài đặt module Cơ sở giáo dục vào cơ sở dữ liệu PostgreSQL, sử dụng lệnh `psql` từ thư mục gốc của dự án:

```powershell
# Thiết lập biến môi trường và chạy script khởi tạo
$env:PGPASSWORD='your_password'; $env:PGCLIENTENCODING='UTF8'
psql -h localhost -U postgres -d warehouse -f sql_pg/co_so_giao_duc/init_co_so_giao_duc.sql
```

## Cấu trúc thư mục

```text
co_so_giao_duc/
├── docs/                           # Tài liệu chi tiết
│   ├── TABLES.md                   # Định nghĩa các bảng
│   ├── FUNCTIONS_IMPORT.md         # Tài liệu hàm Import
│   ├── FUNCTIONS_UPDATE.md         # Tài liệu hàm Update
│   ├── FUNCTIONS_DELETE.md         # Tài liệu hàm Delete
│   └── VIEWS.md                    # Tài liệu các Views
├── tables/                         # Script tạo 13 bảng chính
├── functions/                      # Script tạo các hàm xử lý
│   ├── import/                     # 13 FN_Import_*
│   ├── update/                     # 13 FN_Update_*
│   └── delete/                     # 13 FN_Delete_*
├── views/                          # Script tạo 13 Views
├── init_co_so_giao_duc.sql         # Script tổng hợp khởi tạo module
└── README.md                       # Tài liệu tổng quan module
```

## Danh sách các bảng quản lý

| # | Bảng | Sheet | Mô tả |
|:---:|:---|:---:|:---|
| 1 | `DonViLienKetDaoTao` | DVLKDT | Đơn vị liên kết đào tạo giáo dục|
| 2 | `LichSuDoiTenTruong` | LSDT | Danh sách lịch sử đổi tên trường |
| 3 | `DauMoiLienHe` | DMLH | Danh sách đầu mối liên hệ |
| 4 | `ThongTinKiemDinh_CSGD` | TTKD | Thông tin kiểm định |
| 5 | `CoCauToChuc` | CCTC | Thông tin cơ cấu tổ chức |
| 6 | `ThiDuaKhenThuong` | TDKT | Danh hiệu thi đua, giải thưởng, khen thưởng |
| 7 | `KhoaHoc` | KHOAHOC | Danh sách khóa học |
| 8 | `VanBanTuChu` | VBTC | Danh sách văn bản triển khai quyền thực hiện quyền tự chủ |
| 9 | `HoiDongTruong` | HDT | Danh sách hội đồng trường |
| 10 | `BanGiamHieu` | BGH | Danh sách ban giám hiệu |
| 11 | `BanKiemSoat` | BKS | Danh sách ban kiểm soát |
| 12 | `HoiDongKhoaHocDaoTao` | HDKH | Danh sách hội đồng khoa học đào tạo |
| 13 | `CoDongGopVon` | CD | Danh sách cổ đông góp vốn |

## Tài liệu kỹ thuật chi tiết

*   [Thiết kế cơ sở dữ liệu (Tables)](docs/TABLES.md): Chi tiết cấu trúc, kiểu dữ liệu và ràng buộc của 13 bảng.
*   [Hàm Import dữ liệu](docs/FUNCTIONS_IMPORT.md): Hướng dẫn sử dụng các hàm nạp dữ liệu.
*   [Hàm Update dữ liệu](docs/FUNCTIONS_UPDATE.md): Hướng dẫn cập nhật thông tin cho từng bản ghi theo ID.
*   [Hàm Delete dữ liệu](docs/FUNCTIONS_DELETE.md): Quy trình xóa dữ liệu và Cascade.
*   [Hệ thống Views](docs/VIEWS.md): Danh sách các Views phục vụ báo cáo và tích hợp.

---
*Cập nhật lần cuối: 19/01/2026*
