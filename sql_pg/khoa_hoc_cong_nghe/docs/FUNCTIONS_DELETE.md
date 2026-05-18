# Functions Delete PostgreSQL - Module Khoa học công nghệ

Tài liệu chi tiết về các hàm Delete dữ liệu cho module Khoa học công nghệ.
Các hàm Delete yêu cầu ID của bản ghi cần xóa.

## Tổng quan

| # | Function | Sheet | Mô tả |
|---|----------|-------|-------|
| 1 | [FN_Delete_NhiemVuKHCN](#i-fn_delete_nhiemvukhcn) | TT | Xóa nhiệm vụ khoa học công nghệ |
| 2 | [FN_Delete_TaiSanTriTue](#ii-fn_delete_taisantritue) | TSTT | Xóa tài sản trí tuệ |
| 3 | [FN_Delete_ChuyenGiaoCongNgheVaDaoTao](#iii-fn_delete_chuyengiaocongnghevadaotao) | CGDT | Xóa chuyển giao công nghệ và đào tạo |
| 4 | [FN_Delete_BaiBaoKhoaHoc](#iv-fn_delete_baibaokhoahoc) | BBKH | Xóa bài báo khoa học đã công bố |
| 5 | [FN_Delete_SachDaXuatBan](#v-fn_delete_sachdaxuatban) | SXB | Xóa sách đã xuất bản |
| 6 | [FN_Delete_HoatDongBaoVeMoiTruong](#vi-fn_delete_hoatdongbaovemoitruong) | HDBVMT | Xóa hoạt động bảo vệ môi trường |
| 7 | [FN_Delete_GiaiThuongKHCN](#vii-fn_delete_giaithuongkhcn) | GTKH | Xóa giải thưởng khoa học công nghệ |
| 8 | [FN_Delete_TapChiKhoaHoc](#viii-fn_delete_tapchikhoahoc) | TCKH | Xóa tạp chí khoa học |
| 9 | [FN_Delete_NhomNghienCuuManh](#ix-fn_delete_nhomnghiencuumanh) | NNCM | Xóa nhóm nghiên cứu mạnh |
| 10 | [FN_Delete_DoanhNghiepKHCN](#x-fn_delete_doanhnghiepkhcn) | DNKH | Xóa doanh nghiệp khoa học công nghệ |
| 11 | [FN_Delete_DoiTuongThamGiaKHCN](#xi-fn_delete_doituongthamgiakhcn) | CBTG | Xóa danh sách đối tượng tham gia |

---

## I. [FN_Delete_NhiemVuKHCN](../functions/delete/FN_Delete_NhiemVuKHCN.sql)

### Mô tả
Xóa nhiệm vụ khoa học công nghệ.

### Tham số
| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| `p_ID` | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về
| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi đã xóa |

---

## II. [FN_Delete_TaiSanTriTue](../functions/delete/FN_Delete_TaiSanTriTue.sql)

### Mô tả
Xóa tài sản trí tuệ.

### Tham số
| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| `p_ID` | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về
| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi đã xóa |

---

## III. [FN_Delete_ChuyenGiaoCongNgheVaDaoTao](../functions/delete/FN_Delete_ChuyenGiaoCongNgheVaDaoTao.sql)

### Mô tả
Xóa chuyển giao công nghệ và đào tạo.

### Tham số
| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| `p_ID` | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về
| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi đã xóa |

---

## IV. [FN_Delete_BaiBaoKhoaHoc](../functions/delete/FN_Delete_BaiBaoKhoaHoc.sql)

### Mô tả
Xóa bài báo khoa học đã công bố.

### Tham số
| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| `p_ID` | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về
| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi đã xóa |

---

## V. [FN_Delete_SachDaXuatBan](../functions/delete/FN_Delete_SachDaXuatBan.sql)

### Mô tả
Xóa sách đã xuất bản.

### Tham số
| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| `p_ID` | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về
| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi đã xóa |

---

## VI. [FN_Delete_HoatDongBaoVeMoiTruong](../functions/delete/FN_Delete_HoatDongBaoVeMoiTruong.sql)

### Mô tả
Xóa hoạt động bảo vệ môi trường.

### Tham số
| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| `p_ID` | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về
| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi đã xóa |

---

## VII. [FN_Delete_GiaiThuongKHCN](../functions/delete/FN_Delete_GiaiThuongKHCN.sql)

### Mô tả
Xóa giải thưởng khoa học công nghệ.

### Tham số
| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| `p_ID` | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về
| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi đã xóa |

---

## VIII. [FN_Delete_TapChiKhoaHoc](../functions/delete/FN_Delete_TapChiKhoaHoc.sql)

### Mô tả
Xóa tạp chí khoa học.

### Tham số
| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| `p_ID` | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về
| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi đã xóa |

---

## IX. [FN_Delete_NhomNghienCuuManh](../functions/delete/FN_Delete_NhomNghienCuuManh.sql)

### Mô tả
Xóa nhóm nghiên cứu mạnh.

### Tham số
| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| `p_ID` | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về
| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi đã xóa |

---

## X. [FN_Delete_DoanhNghiepKHCN](../functions/delete/FN_Delete_DoanhNghiepKHCN.sql)

### Mô tả
Xóa doanh nghiệp khoa học công nghệ.

### Tham số
| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| `p_ID` | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về
| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi đã xóa |

---

## XI. [FN_Delete_DoiTuongThamGiaKHCN](../functions/delete/FN_Delete_DoiTuongThamGiaKHCN.sql)

### Mô tả
Xóa danh sách đối tượng tham gia.

### Tham số
| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| `p_ID` | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về
| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi đã xóa |
