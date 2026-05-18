# Functions Delete PostgreSQL - Module Hợp tác doanh nghiệp

Tài liệu chi tiết về hàm Delete dữ liệu cho module Hợp tác doanh nghiệp.
Hàm Delete yêu cầu ID của bản ghi cần xóa.

## Tổng quan

| # | Function | Sheet | Mô tả |
|---|----------|-------|-------|
| 1 | [FN_Delete_ToChucHopTacDoanhNghiep](#i-fn_delete_tochuchoptacdoanhnghiep) | TCHTDN | Xóa thông tin tổ chức hợp tác doanh nghiệp |

---

## I. [FN_Delete_ToChucHopTacDoanhNghiep](../functions/delete/FN_Delete_ToChucHopTacDoanhNghiep.sql)

### Mô tả
Xóa thông tin tổ chức hợp tác doanh nghiệp theo ID.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Mô tả |
|---|---------|------|----------|-------|
| 1 | `p_ToChucHopTacID` | INT | Có | ID bản ghi tổ chức hợp tác doanh nghiệp cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi đã xóa |

---
*Cập nhật lần cuối: 18/01/2026*