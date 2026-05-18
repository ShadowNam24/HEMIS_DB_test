# Functions Update PostgreSQL - Module Hợp tác doanh nghiệp

Tài liệu chi tiết về các hàm Update dữ liệu cho module Hợp tác doanh nghiệp.
Các hàm Update yêu cầu ID của bản ghi cần cập nhật và các tham số tùy chọn tương ứng với các trường dữ liệu. Nếu tham số được truyền vào là `NULL` (hoặc rỗng đối với chuỗi), giá trị cũ trong cơ sở dữ liệu sẽ được giữ nguyên (không thay đổi).

## Tổng quan

| # | Function | Sheet | Mô tả |
|---|----------|-------|-------|
| 1 | [FN_Update_ToChucHopTacDoanhNghiep](#i-fn_update_tochuchoptacdoanhnghiep) | TCHTDN | Cập nhật thông tin tổ chức hợp tác doanh nghiệp |

---

## I. [FN_Update_ToChucHopTacDoanhNghiep](../functions/update/FN_Update_ToChucHopTacDoanhNghiep.sql)

### Mô tả
Cập nhật thông tin tổ chức hợp tác doanh nghiệp. Chỉ cập nhật các trường được truyền vào (không NULL), các trường NULL sẽ giữ nguyên giá trị cũ.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ToChucHopTacID` | INT | Có | | ID bản ghi tổ chức hợp tác doanh nghiệp cần cập nhật |
| 2 | `p_MaHopTacDoanhNghiep` | VARCHAR(50) | Không | | Mã hợp tác doanh nghiệp |
| 3 | `p_TenHopTacDoanhNghiep` | VARCHAR(500) | Không | | Tên hợp tác doanh nghiệp |
| 4 | `p_NoiDungHopTac` | TEXT | Không | | Nội dung hợp tác |
| 5 | `p_NgayKyKet` | VARCHAR(10) | Không | | Ngày tháng năm ký kết |
| 6 | `p_KetQuaHopTac` | TEXT | Không | | Kết quả hợp tác |
| 7 | `p_MaLoaiDeAn` | INT | Không | [`DM_LoaiToChuc(Ma)`](../../danh_muc/tables/DM_LoaiToChuc.sql) | Mã loại đề án |
| 8 | `p_GiaTriGiaoDichKHCN` | DECIMAL(18,2) | Không | | Giá trị giao dịch của thị trường KH&CN |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi đã cập nhật |

---
*Cập nhật lần cuối: 18/01/2026*