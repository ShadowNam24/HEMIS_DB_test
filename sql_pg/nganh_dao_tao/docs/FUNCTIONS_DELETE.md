# Functions Delete PostgreSQL - Module Ngành đào tạo

Tài liệu chi tiết về các hàm Delete dữ liệu cho module Ngành đào tạo.
Các hàm Delete chủ yếu yêu cầu ID của bản ghi cần xóa.

## Tổng quan

| # | Function | Sheet | Mô tả |
|---|----------|-------|-------|
| 1 | [FN_Delete_DanhSachNganh](#i-fn_delete_danhsachnganh) | TT | Xóa danh sách ngành đào tạo |
| 2 | [FN_Delete_ThongTinKhoiNganh](#ii-fn_delete_thongtinkhoinganh) | KNDT | Xóa thông tin khối ngành |
| 3 | [FN_Delete_ThongTinLinhVucDaoTao](#iii-fn_delete_thongtinlinhvucdaotao) | LVDT | Xóa thông tin lĩnh vực đào tạo |
| 4 | [FN_Delete_ThongTinNhomNganhDaoTao](#iv-fn_delete_thongtinnhomnganhdaotao) | NNDT | Xóa thông tin nhóm ngành đào tạo |
| 5 | [FN_Delete_LoaiHinhDaoTaoKhac](#v-fn_delete_loaihinhdaotaokhac) | LHDT | Xóa danh sách các loại hình đào tạo khác được cho phép mở ngành |
| 6 | [FN_Delete_DanhSachHinhThucDaoTao](#vi-fn_delete_danhsachhinhthucdaotao) | HTDT | Xóa danh sách hình thức đào tạo |

---

## I. [FN_Delete_DanhSachNganh](../functions/delete/FN_Delete_DanhSachNganh.sql)

### Mô tả
Xóa thông tin danh sách ngành đào tạo.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Mô tả |
|---|---------|------|----------|-------|
| 1 | `p_DanhSachNganhID` | INT | Có | ID bản ghi Danh sách ngành đào tạo |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi đã xóa |

---

## II. [FN_Delete_ThongTinKhoiNganh](../functions/delete/FN_Delete_ThongTinKhoiNganh.sql)

### Mô tả
Xóa thông tin khối ngành.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Mô tả |
|---|---------|------|----------|-------|
| 1 | `p_ID` | INT | Có | ID bản ghi Thông tin khối ngành |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi đã xóa |

---

## III. [FN_Delete_ThongTinLinhVucDaoTao](../functions/delete/FN_Delete_ThongTinLinhVucDaoTao.sql)

### Mô tả
Xóa thông tin lĩnh vực đào tạo.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Mô tả |
|---|---------|------|----------|-------|
| 1 | `p_ID` | INT | Có | ID bản ghi Thông tin lĩnh vực đào tạo |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi đã xóa |

---

## IV. [FN_Delete_ThongTinNhomNganhDaoTao](../functions/delete/FN_Delete_ThongTinNhomNganhDaoTao.sql)

### Mô tả
Xóa thông tin nhóm ngành đào tạo.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Mô tả |
|---|---------|------|----------|-------|
| 1 | `p_ID` | INT | Có | ID bản ghi Thông tin nhóm ngành đào tạo |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi đã xóa |

---

## V. [FN_Delete_LoaiHinhDaoTaoKhac](../functions/delete/FN_Delete_LoaiHinhDaoTaoKhac.sql)

### Mô tả
Xóa thông tin loại hình đào tạo khác.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Mô tả |
|---|---------|------|----------|-------|
| 1 | `p_ID` | INT | Có | ID bản ghi danh sách các loại hình đào tạo khác được cho phép mở ngành |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi đã xóa |

---

## VI. [FN_Delete_DanhSachHinhThucDaoTao](../functions/delete/FN_Delete_DanhSachHinhThucDaoTao.sql)

### Mô tả
Xóa thông tin hình thức đào tạo.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Mô tả |
|---|---------|------|----------|-------|
| 1 | `p_ID` | INT | Có | ID bản ghi danh sách hình thức đào tạo |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi đã xóa |

---
*Cập nhật lần cuối: 18/01/2026*
