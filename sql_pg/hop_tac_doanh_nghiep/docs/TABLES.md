# Tables PostgreSQL - Module Hợp tác doanh nghiệp

Tài liệu mô tả chi tiết bảng PostgreSQL trong module Hợp tác doanh nghiệp.

> [!NOTE]
> Tất cả các bảng đều có khóa chính là `ID` (SERIAL) và các trường audit `CreatedAt`, `UpdatedAt`.

---

## Tổng quan Tables

| # | Bảng | Sheet | Mô tả |
|---|------|-------|-------|
| 1 | [ToChucHopTacDoanhNghiep](#i-tochuchoptacdoanhnghiep) | TCHTDN | Danh sách tổ chức hợp tác doanh nghiệp |

---

## I. [ToChucHopTacDoanhNghiep](../tables/ToChucHopTacDoanhNghiep.sql)

Danh sách tổ chức hợp tác doanh nghiệp.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | MaHopTacDoanhNghiep | VARCHAR(50) | NOT NULL, UNIQUE | | Mã hợp tác doanh nghiệp |
| 3 | TenHopTacDoanhNghiep | VARCHAR(500) | NOT NULL | | Tên hợp tác doanh nghiệp |
| 4 | NoiDungHopTac | TEXT | | | Nội dung hợp tác |
| 5 | NgayKyKet | DATE | NOT NULL | | Ngày tháng năm ký kết |
| 6 | KetQuaHopTac | TEXT | | | Kết quả hợp tác |
| 7 | MaLoaiDeAn | INT | | [`DM_LoaiToChuc(Ma)`](../../danh_muc/tables/DM_LoaiToChuc.sql) | Mã loại đề án |
| 8 | GiaTriGiaoDichKHCN | DECIMAL(18,2) | | | Giá trị giao dịch của thị trường KH&CN |

### Indexes

- `IX_TCHTDN_TenHopTac`
- `IX_TCHTDN_NgayKyKet`
- `IX_TCHTDN_MaLoaiDeAn`

---
*Cập nhật lần cuối: 18/01/2026*