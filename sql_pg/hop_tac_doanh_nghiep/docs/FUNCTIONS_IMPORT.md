# Functions Import PostgreSQL - Module Hợp tác doanh nghiệp

Tài liệu chi tiết về các hàm Import dữ liệu cho module Hợp tác doanh nghiệp.

## Tổng quan

| # | Function | Sheet | Mô tả |
|---|----------|-------|-------|
| 1 | [FN_Import_ToChucHopTacDoanhNghiep](#i-fn_import_tochuchoptacdoanhnghiep) | TCHTDN | Import thông tin tổ chức hợp tác doanh nghiệp |

---

## I. [FN_Import_ToChucHopTacDoanhNghiep](../functions/import/FN_Import_ToChucHopTacDoanhNghiep.sql)

### Mô tả
Import thông tin tổ chức hợp tác doanh nghiệp. Hàm thực hiện kiểm tra trùng lặp theo mã hợp tác doanh nghiệp. Nếu đã tồn tại sẽ cập nhật (Update), nếu chưa sẽ thêm mới (Insert). Đồng thời validate các mã danh mục (Loại đề án).

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_MaHopTacDoanhNghiep` | VARCHAR(50) | Có | | Mã hợp tác doanh nghiệp |
| 2 | `p_TenHopTacDoanhNghiep` | VARCHAR(500) | Có | | Tên hợp tác doanh nghiệp |
| 3 | `p_NgayKyKet` | VARCHAR(10) | Có | | Ngày tháng năm ký kết |
| 4 | `p_NoiDungHopTac` | TEXT | Không | | Nội dung hợp tác |
| 5 | `p_KetQuaHopTac` | TEXT | Không | | Kết quả hợp tác |
| 6 | `p_MaLoaiDeAn` | INT | Không | [`DM_LoaiToChuc(Ma)`](../../danh_muc/tables/DM_LoaiToChuc.sql) | Mã loại đề án |
| 7 | `p_GiaTriGiaoDichKHCN` | DECIMAL(18,2) | Không | | Giá trị giao dịch của thị trường KH&CN |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | Trạng thái: `INSERTED`, `UPDATED` hoặc lỗi bắt đầu bằng `ERROR|...` |
| 2 | `ID` | INT | ID của bản ghi trong bảng `ToChucHopTacDoanhNghiep` (nếu thành công) |

---
*Cập nhật lần cuối: 18/01/2026*