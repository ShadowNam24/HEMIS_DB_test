# Tables PostgreSQL - Module Văn bằng chứng chỉ

Tài liệu mô tả chi tiết 1 bảng PostgreSQL trong module Văn bằng chứng chỉ.

> [!NOTE]
> Tất cả các bảng đều có khóa chính là `ID` (SERIAL) và các trường audit `CreatedAt`, `UpdatedAt`.

---

## Tổng quan Tables

| # | Bảng | Sheet | Mô tả |
|---|------|-------|-------|
| 1 | [VanBang](#i-vanbang) | VanBang | Danh sách văn bằng, chứng chỉ |

---

## I. [VanBang](../tables/VanBang.sql)

Lưu trữ danh sách văn bằng, chứng chỉ.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | SoCCCD | VARCHAR(50) | NOT NULL | | Số CCCD/Hộ chiếu |
| 3 | HoVaTen | VARCHAR(255) | NOT NULL | | Họ và tên |
| 4 | TenVanBang | VARCHAR(255) | NOT NULL | | Tên văn bằng |
| 5 | MaChuongTrinhDaoTao | VARCHAR(50) | NOT NULL | [`ChuongTrinhDaoTao(MaChuongTrinhDaoTao)`](../../chuong_trinh_dao_tao/tables/ChuongTrinhDaoTao.sql) | Mã Chương trình đào tạo |
| 6 | TenDonViCapBang | VARCHAR(255) | | | Tên đơn vị bằng cấp |
| 7 | NgayCap | TIMESTAMP | | | Ngày tháng năm cấp |
| 8 | NamTotNghiep | INT | NOT NULL | | Năm tốt nghiệp |
| 9 | MaLoaiTotNghiep | VARCHAR(2) | NOT NULL | [`DM_LoaiTotNghiep(Ma)`](../../danh_muc/tables/DM_LoaiTotNghiep.sql) | Mã loại tốt nghiệp |
| 10 | SoQuyetDinhCongNhanTotNghiep | VARCHAR(100) | NOT NULL | | Số quyết định công nhận tốt nghiệp |
| 11 | NgayQuyetDinhCongNhanTotNghiep | TIMESTAMP | NOT NULL | | Ngày quyết định công nhận tốt nghiệp |
| 12 | SoHieuVanBang | VARCHAR(100) | NOT NULL | | Số hiệu văn bằng |
| 13 | SoVaoSoGocCapVanBang | VARCHAR(100) | NOT NULL | | Số vào sổ gốc cấp văn bằng |
| 14 | SoQuyetDinhThanhLapHoiDong | VARCHAR(100) | | | Số quyết định thành lập hội đồng đánh giá luận văn/luận án |
| 15 | NgayBaoVe | TIMESTAMP | | | Ngày tháng năm bảo vệ |
| 16 | LinkFileScan | VARCHAR(1000) | | | Link,file Scan |

### Indexes

- `IX_VanBang_SoCCCD`
- `IX_VanBang_MaChuongTrinhDaoTao`
- `IX_VanBang_MaLoaiTotNghiep`

---
*Cập nhật lần cuối: 19/01/2026*