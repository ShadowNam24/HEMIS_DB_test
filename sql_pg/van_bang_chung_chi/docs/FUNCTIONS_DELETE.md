# Functions Delete PostgreSQL - Module Văn bằng chứng chỉ

Tài liệu chi tiết về các hàm Delete dữ liệu cho module Văn bằng chứng chỉ.
Các hàm Delete yêu cầu ID của bản ghi cần xóa và trả về kết quả xóa (`DELETED` hoặc `ERROR`).

## Tổng quan

| # | Function | Sheet | Mô tả |
|---|----------|-------|-------|
| 1 | [FN_Delete_VanBang](#i-fn_delete_vanbang) | VanBang | Xóa danh sách văn bằng, chứng chỉ |

---

## I. [FN_Delete_VanBang](../functions/delete/FN_Delete_VanBang.sql)

### Mô tả
Xóa danh sách văn bằng, chứng chỉ.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `VanBang` đã xóa |

---
*Cập nhật lần cuối: 19/01/2026*
