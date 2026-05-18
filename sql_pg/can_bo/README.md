# HEMIS Data Warehouse - Module Cán bộ

Module quản lý thông tin cán bộ, công chức, viên chức và giảng viên trong hệ thống HEMIS Data Warehouse (Phiên bản PostgreSQL).

> [!IMPORTANT]
> **Yêu cầu tiên quyết:** Trước khi cài đặt module này, cần phải khởi tạo module sau:
> 1. [Danh mục](../danh_muc): Cung cấp hệ thống bảng danh mục dùng chung.

## Thống kê tài nguyên

| Loại tài nguyên | Số lượng | Tài liệu chi tiết |
|:---|:---:|:---|
| **Bảng dữ liệu (Tables)** | 22 | [TABLES.md](docs/TABLES.md) |
| **Hàm nạp dữ liệu (Import)** | 22 | [FUNCTIONS_IMPORT.md](docs/FUNCTIONS_IMPORT.md) |
| **Hàm cập nhật (Update)** | 22 | [FUNCTIONS_UPDATE.md](docs/FUNCTIONS_UPDATE.md) |
| **Hàm xóa (Delete)** | 22 | [FUNCTIONS_DELETE.md](docs/FUNCTIONS_DELETE.md) |
| **Giao diện dữ liệu (Views)** | 22 | [VIEWS.md](docs/VIEWS.md) |
| **Tổng cộng** | **110** | |

## Hướng dẫn cài đặt

Để cài đặt module Cán bộ vào cơ sở dữ liệu PostgreSQL, sử dụng lệnh `psql` từ thư mục gốc của dự án:

```powershell
# Thiết lập biến môi trường và chạy script khởi tạo
$env:PGPASSWORD='your_password'; $env:PGCLIENTENCODING='UTF8'
psql -h localhost -U postgres -d warehouse -f sql_pg/can_bo/init_can_bo.sql
```

## Cấu trúc thư mục

```text
can_bo/
├── docs/                       # Tài liệu chi tiết
│   ├── TABLES.md               # Định nghĩa các bảng
│   ├── FUNCTIONS_IMPORT.md     # Tài liệu hàm Import
│   ├── FUNCTIONS_UPDATE.md     # Tài liệu hàm Update
│   ├── FUNCTIONS_DELETE.md     # Tài liệu hàm Delete
│   └── VIEWS.md                # Tài liệu các Views
├── tables/                     # Script tạo 22 bảng chính
├── functions/                  # Script tạo các hàm xử lý
│   ├── import/                 # 22 FN_Import_*
│   ├── update/                 # 22 FN_Update_*
│   └── delete/                 # 22 FN_Delete_*
├── views/                      # Script tạo 22 Views
├── init_can_bo.sql             # Script tổng hợp khởi tạo module
└── README.md                   # Tài liệu tổng quan module
```

## Danh sách các bảng quản lý

| # | Bảng | Sheet | Mô tả |
|:---:|:---|:---:|:---|
| 1 | `CanBo` | TT | Danh sách đội ngũ |
| 2 | `DonViCongTac` | DVCT | Danh sách đơn vị công tác/ phòng ban của cán bộ/ giảng viên |
| 3 | `GiaoVienQPAN` | QPAN | Giáo viên QPAN |
| 4 | `GiangVienNuocNgoai` | GVNN | Giảng viên nước ngoài giảng dạy tại Việt Nam |
| 5 | `LinhVucNghienCuuCanBo` | NCCS | Lĩnh vực nghiên cứu của cán bộ/ giảng viên |
| 6 | `QuaTrinhCongTac` | QTCT | Quá trình công tác của cán bộ/ giảng viên |
| 7 | `NganhGiangDay` | NGD | Danh sách ngành giảng dạy của cán bộ/ giảng viên |
| 8 | `TrinhDoTiengDanToc` | TDT | Trình độ tiếng dân tộc |
| 9 | `DonViThinhGiang` | DVTG | Danh sách đơn vị thỉnh giảng của cán bộ/ giảng viên |
| 10 | `PhuCap` | PC | Phụ cấp |
| 11 | `DienBienLuong` | DBL | Diễn biến lương |
| 12 | `QuaTrinhDaoTao` | QTDT | Danh sách quá trình đào tạo của cán bộ/ giảng viên |
| 13 | `BoiDuongTapHuan` | BDTH | Danh sách khóa bồi dưỡng tập huấn tham gia của cán bộ/ giảng viên |
| 14 | `HuongDanHocVien` | HDHV | Danh sách cán bộ/ giảng viên hướng dẫn thành công SV/HV/NCS |
| 15 | `KhenThuongCanBo` | KT | Danh hiệu thi đua, giải thưởng, khen thưởng cán bộ/ giảng viên |
| 16 | `KyLuatCanBo` | KL | Danh sách kỷ luật cán bộ/ giảng viên |
| 17 | `DanhGiaXepLoai` | DGXL | Đánh giá xếp loại cán bộ, giảng viên |
| 18 | `HopDongLaoDong` | HDLD | Danh sách hợp đồng |
| 19 | `HopDongThinhGiang` | HDTG | Danh sách hợp đồng thỉnh giảng |
| 20 | `DoiTuongChinhSachCanBo` | DTCS | Đối tượng chính sách |
| 21 | `ChucDanhKhoaHocCanBo` | CDKH | Chức danh khoa học của cán bộ giảng viên |
| 22 | `NganhDungTenGiangDay` | DTMN | Ngành đứng tên giảng dạy |

## Tài liệu kỹ thuật chi tiết

*   [Thiết kế cơ sở dữ liệu (Tables)](docs/TABLES.md): Chi tiết cấu trúc, kiểu dữ liệu và ràng buộc của 22 bảng.
*   [Hàm Import dữ liệu](docs/FUNCTIONS_IMPORT.md): Hướng dẫn sử dụng các hàm nạp dữ liệu.
*   [Hàm Update dữ liệu](docs/FUNCTIONS_UPDATE.md): Hướng dẫn cập nhật thông tin cho từng bản ghi theo ID.
*   [Hàm Delete dữ liệu](docs/FUNCTIONS_DELETE.md): Quy trình xóa dữ liệu và Cascade.
*   [Hệ thống Views](docs/VIEWS.md): Danh sách các Views phục vụ báo cáo và tích hợp.

---
*Cập nhật lần cuối: 19/01/2026*
