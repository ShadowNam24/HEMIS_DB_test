# Functions Delete PostgreSQL - Module Tuyển sinh

Tài liệu chi tiết về các hàm Delete dữ liệu cho module Tuyển sinh.
Các hàm Delete chủ yếu yêu cầu ID của bản ghi cần xóa.

## Tổng quan

| # | Function | Sheet | Mô tả |
|---|----------|-------|-------|
| 1 | [FN_Delete_ChiTieuTuyenSinh](#i-fn_delete_chitieutuyensinh) | CTN | Xóa chỉ tiêu tuyển sinh theo ngành |
| 2 | [FN_Delete_DuLieuTrungTuyen](#ii-fn_delete_dulieutrungtuyen) | DLTT | Xóa dữ liệu thí sinh trúng tuyển |

---

## I. [FN_Delete_ChiTieuTuyenSinh](../functions/delete/FN_Delete_ChiTieuTuyenSinh.sql)

### Mô tả
Xóa thông tin chỉ tiêu tuyển sinh theo ID.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ChiTieuTuyenSinhID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi đã xóa |

---

## II. [FN_Delete_DuLieuTrungTuyen](../functions/delete/FN_Delete_DuLieuTrungTuyen.sql)

### Mô tả
Xóa thông tin thí sinh trúng tuyển theo ID.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_DuLieuTrungTuyenID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi đã xóa |

---
*Cập nhật lần cuối: 19/01/2026*