# Functions Delete PostgreSQL - Module Người học

Tài liệu chi tiết về các hàm Delete dữ liệu cho module Người học.
Các hàm Delete yêu cầu ID của bản ghi cần xóa và trả về kết quả xóa (`DELETED`, `NOT_FOUND` hoặc `ERROR`).

> [!CAUTION]
> Hàm `FN_Delete_ThongTinChung` sẽ xóa toàn bộ dữ liệu liên quan đến người học (CASCADE DELETE). Các hàm xóa khác chỉ xóa bản ghi được chỉ định.

## Tổng quan

| # | Function | Sheet | Mô tả |
|---|----------|-------|-------|
| 1 | [FN_Delete_ThongTinChung](#i-fn_delete_thongtinchung) | TT | Xóa thông tin chung học viên và toàn bộ dữ liệu liên quan |
| 2 | [FN_Delete_HocTapSinhVien](#ii-fn_delete_hoctapsinhvien) | HT_SV | Xóa thông tin học tập sinh viên (Đại học) |
| 3 | [FN_Delete_HocTapHocVien](#iii-fn_delete_hoctaphocvien) | HT_HV | Xóa thông tin học tập học viên (Cao học) |
| 4 | [FN_Delete_HocTapNghienCuuSinh](#iv-fn_delete_hoctapnghiencuusinh) | HT_NCS | Xóa thông tin học tập nghiên cứu sinh (Tiến sĩ) |
| 5 | [FN_Delete_GiaoDucTheChat](#v-fn_delete_giaoducthechat) | GDTC | Xóa thông tin người học giáo dục thể chất |
| 6 | [FN_Delete_ViPham](#vi-fn_delete_vipham) | VP | Xóa thông tin học vi phạm |
| 7 | [FN_Delete_HocBong](#vii-fn_delete_hocbong) | HP | Xóa thông tin học bổng |
| 8 | [FN_Delete_ViecLamSauTotNghiep](#viii-fn_delete_vieclamsautotnghiep) | VL | Xóa thông tin việc làm sau tốt nghiệp |
| 9 | [FN_Delete_KhenThuong](#ix-fn_delete_khenthuong) | KT | Xóa danh hiệu thi đua, giải thưởng, khen thưởng người học |
| 10 | [FN_Delete_KyLuat](#x-fn_delete_kyluat) | KL | Xóa kỷ luật người học |
| 11 | [FN_Delete_VayTinDung](#xi-fn_delete_vaytindung) | VTD | Xóa người học vay tín dụng |

---

## I. [FN_Delete_ThongTinChung](../functions/delete/FN_Delete_ThongTinChung.sql)

### Mô tả
Xóa thông tin chung học viên và **toàn bộ dữ liệu liên quan** (CASCADE DELETE).

> [!WARNING]
> Hàm này sẽ xóa tất cả các bản ghi liên quan trong các bảng: HocTapSinhVien, HocTapHocVien, HocTapNghienCuuSinh, GiaoDucTheChat, ViPham, HocBong, ViecLamSauTotNghiep, KhenThuong, KyLuat, VayTinDung.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_NguoiHocID` | INT | Có | | ID bản ghi Người học cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `NguoiHoc` đã xóa |

---

## II. [FN_Delete_HocTapSinhVien](../functions/delete/FN_Delete_HocTapSinhVien.sql)

### Mô tả
Xóa thông tin học tập sinh viên (Đại học).

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HocTapSinhVienID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `HocTapSinhVien` đã xóa |

---

## III. [FN_Delete_HocTapHocVien](../functions/delete/FN_Delete_HocTapHocVien.sql)

### Mô tả
Xóa thông tin học tập học viên (Cao học).

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HocTapHVID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `HocTapHocVien` đã xóa |

---

## IV. [FN_Delete_HocTapNghienCuuSinh](../functions/delete/FN_Delete_HocTapNghienCuuSinh.sql)

### Mô tả
Xóa thông tin học tập nghiên cứu sinh (Tiến sĩ).

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HocTapNCSID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `HocTapNghienCuuSinh` đã xóa |

---

## V. [FN_Delete_GiaoDucTheChat](../functions/delete/FN_Delete_GiaoDucTheChat.sql)

### Mô tả
Xóa thông tin người học giáo dục thể chất.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_GiaoDucTheChatID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `GiaoDucTheChat` đã xóa |

---

## VI. [FN_Delete_ViPham](../functions/delete/FN_Delete_ViPham.sql)

### Mô tả
Xóa thông tin học vi phạm.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ViPhamID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `ViPham` đã xóa |

---

## VII. [FN_Delete_HocBong](../functions/delete/FN_Delete_HocBong.sql)

### Mô tả
Xóa thông tin học bổng.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HocBongID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `HocBong` đã xóa |

---

## VIII. [FN_Delete_ViecLamSauTotNghiep](../functions/delete/FN_Delete_ViecLamSauTotNghiep.sql)

### Mô tả
Xóa thông tin việc làm sau tốt nghiệp.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ViecLamID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `ViecLamSauTotNghiep` đã xóa |

---

## IX. [FN_Delete_KhenThuong](../functions/delete/FN_Delete_KhenThuong.sql)

### Mô tả
Xóa danh hiệu thi đua, giải thưởng, khen thưởng người học.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_KhenThuongID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `KhenThuong` đã xóa |

---

## X. [FN_Delete_KyLuat](../functions/delete/FN_Delete_KyLuat.sql)

### Mô tả
Xóa kỷ luật người học.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_KyLuatID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `KyLuat` đã xóa |

---

## XI. [FN_Delete_VayTinDung](../functions/delete/FN_Delete_VayTinDung.sql)

### Mô tả
Xóa người học vay tín dụng.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_VayTinDungID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `VayTinDung` đã xóa |

---
*Cập nhật lần cuối: 17/01/2026*
