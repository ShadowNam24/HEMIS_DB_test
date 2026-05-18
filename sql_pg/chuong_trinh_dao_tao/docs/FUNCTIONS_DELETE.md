# Functions Delete PostgreSQL - Module Chương trình đào tạo

Tài liệu chi tiết về các hàm Delete dữ liệu cho module Chương trình đào tạo.
Các hàm Delete yêu cầu ID của bản ghi cần xóa và trả về kết quả xóa (`DELETED`, `NOT_FOUND` hoặc `ERROR`).

> [!CAUTION]
> Hàm `FN_Delete_ChuongTrinhDaoTao` sẽ xóa toàn bộ dữ liệu liên quan đến chương trình đào tạo (CASCADE DELETE). Các hàm xóa khác chỉ xóa bản ghi được chỉ định.

## Tổng quan

| # | Function | Sheet | Mô tả |
|---|----------|-------|-------|
| 1 | [FN_Delete_ChuongTrinhDaoTao](#i-fn_delete_chuongtrinhdaotao) | CTDT | Xóa chương trình đào tạo và toàn bộ dữ liệu liên quan |
| 2 | [FN_Delete_NamApDung](#ii-fn_delete_namapdung) | NAD | Xóa danh sách đào tạo năm áp dụng |
| 3 | [FN_Delete_QuyetDinhCapPhep](#iii-fn_delete_quyetdinhcapphep) | CPCT | Xóa quyết định cấp phép chương trình |
| 4 | [FN_Delete_ThongTinKiemDinh](#iv-fn_delete_thongtinkiemdinh) | TTKD | Xóa thông tin kiểm định của chương trình |
| 5 | [FN_Delete_GiaHan](#v-fn_delete_giahan) | GH | Xóa danh sách gia hạn chương trình đào tạo |
| 6 | [FN_Delete_NgonNguGiangDay](#vi-fn_delete_ngonngugiangday) | NN | Xóa danh sách ngôn ngữ giảng dạy |

---

## I. [FN_Delete_ChuongTrinhDaoTao](../functions/delete/FN_Delete_ChuongTrinhDaoTao.sql)

### Mô tả
Xóa chương trình đào tạo và **toàn bộ dữ liệu liên quan** (CASCADE DELETE).

> [!WARNING]
> Hàm này sẽ xóa tất cả các bản ghi liên quan trong các bảng: NamApDung, QuyetDinhCapPhep, ThongTinKiemDinh_CTDT, GiaHan, NgonNguGiangDay.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi Chương trình đào tạo cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `ChuongTrinhDaoTao` đã xóa |

---

## II. [FN_Delete_NamApDung](../functions/delete/FN_Delete_NamApDung.sql)

### Mô tả
Xóa danh sách đào tạo năm áp dụng.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `NamApDung` đã xóa |

---

## III. [FN_Delete_QuyetDinhCapPhep](../functions/delete/FN_Delete_QuyetDinhCapPhep.sql)

### Mô tả
Xóa quyết định cấp phép chương trình.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `QuyetDinhCapPhep` đã xóa |

---

## IV. [FN_Delete_ThongTinKiemDinh](../functions/delete/FN_Delete_ThongTinKiemDinh.sql)

### Mô tả
Xóa thông tin kiểm định của chương trình.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `ThongTinKiemDinh_CTDT` đã xóa |

---

## V. [FN_Delete_GiaHan](../functions/delete/FN_Delete_GiaHan.sql)

### Mô tả
Xóa danh sách gia hạn chương trình đào tạo.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `GiaHan` đã xóa |

---

## VI. [FN_Delete_NgonNguGiangDay](../functions/delete/FN_Delete_NgonNguGiangDay.sql)

### Mô tả
Xóa danh sách ngôn ngữ giảng dạy.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `NgonNguGiangDay` đã xóa |

---
*Cập nhật lần cuối: 19/01/2026*
