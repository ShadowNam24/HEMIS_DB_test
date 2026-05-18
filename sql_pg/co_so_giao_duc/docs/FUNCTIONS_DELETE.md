# Functions Delete PostgreSQL - Module Cơ sở giáo dục

Tài liệu chi tiết về các hàm Delete dữ liệu cho module Cơ sở giáo dục.
Các hàm Delete yêu cầu ID của bản ghi cần xóa và trả về kết quả xóa (`DELETED`, `NOT_FOUND` hoặc `ERROR`).

> [!CAUTION]
> Hàm `FN_Delete_CoCauToChuc` sẽ thực hiện xóa đệ quy. Nếu xóa một phòng ban cha, tất cả các phòng ban con của nó cũng sẽ bị xóa.

## Tổng quan

| # | Function | Sheet | Mô tả |
|---|----------|-------|-------|
| 1 | [FN_Delete_DonViLienKetDaoTao](#i-fn_delete_donvilienketdaotao) | DVLKDT | Xóa thông tin Đơn vị liên kết đào tạo |
| 2 | [FN_Delete_LichSuDoiTenTruong](#ii-fn_delete_lichsudoitentruong) | LSDT | Xóa thông tin Lịch sử đổi tên trường |
| 3 | [FN_Delete_DauMoiLienHe](#iii-fn_delete_daumoilienhe) | DMLH | Xóa thông tin Đầu mối liên hệ |
| 4 | [FN_Delete_ThongTinKiemDinh_CSGD](#iv-fn_delete_thongtinkiemdinh_csgd) | TTKD | Xóa thông tin kiểm định cơ sở giáo dục |
| 5 | [FN_Delete_CoCauToChuc](#v-fn_delete_cocautochuc) | CCTC | Xóa thông tin Cơ cấu tổ chức |
| 6 | [FN_Delete_ThiDuaKhenThuong](#vi-fn_delete_thiduakhenthuong) | TDKT | Xóa thông tin Thi đua khen thưởng |
| 7 | [FN_Delete_KhoaHoc](#vii-fn_delete_khoahoc) | KHOAHOC | Xóa thông tin Khóa học |
| 8 | [FN_Delete_VanBanTuChu](#viii-fn_delete_vanbantuchu) | VBTC | Xóa thông tin Văn bản tự chủ |
| 9 | [FN_Delete_HoiDongTruong](#ix-fn_delete_hoidongtruong) | HDT | Xóa thông tin Hội đồng trường |
| 10 | [FN_Delete_BanGiamHieu](#x-fn_delete_bangiamhieu) | BGH | Xóa thông tin Ban giám hiệu |
| 11 | [FN_Delete_BanKiemSoat](#xi-fn_delete_bankiemsoat) | BKS | Xóa thông tin Ban kiểm soát |
| 12 | [FN_Delete_HoiDongKhoaHocDaoTao](#xii-fn_delete_hoidongkhoahocdaotao) | HDKH | Xóa thông tin Hội đồng khoa học đào tạo |
| 13 | [FN_Delete_CoDongGopVon](#xiii-fn_delete_codonggopvon) | CD | Xóa thông tin Cổ đông góp vốn |

---

## I. [FN_Delete_DonViLienKetDaoTao](../functions/delete/FN_Delete_DonViLienKetDaoTao.sql)

### Mô tả
Xóa thông tin đơn vị liên kết đào tạo.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `DonViLienKetDaoTao` đã xóa |

---

## II. [FN_Delete_LichSuDoiTenTruong](../functions/delete/FN_Delete_LichSuDoiTenTruong.sql)

### Mô tả
Xóa thông tin lịch sử đổi tên trường.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `LichSuDoiTenTruong` đã xóa |

---

## III. [FN_Delete_DauMoiLienHe](../functions/delete/FN_Delete_DauMoiLienHe.sql)

### Mô tả
Xóa thông tin đầu mối liên hệ.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `DauMoiLienHe` đã xóa |

---

## IV. [FN_Delete_ThongTinKiemDinh_CSGD](../functions/delete/FN_Delete_ThongTinKiemDinh_CSGD.sql)

### Mô tả
Xóa thông tin kiểm định cơ sở giáo dục.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `ThongTinKiemDinh_CSGD` đã xóa |

---

## V. [FN_Delete_CoCauToChuc](../functions/delete/FN_Delete_CoCauToChuc.sql)

### Mô tả
Xóa thông tin cơ cấu tổ chức.

> [!WARNING]
> Hàm này thực hiện xóa đệ quy. Nếu xóa một phòng ban cha, tất cả các phòng ban con của nó cũng sẽ bị xóa.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `NOT_FOUND` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `CoCauToChuc` đã xóa |

---

## VI. [FN_Delete_ThiDuaKhenThuong](../functions/delete/FN_Delete_ThiDuaKhenThuong.sql)

### Mô tả
Xóa thông tin thi đua, giải thưởng, khen thưởng.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `ThiDuaKhenThuong` đã xóa |

---

## VII. [FN_Delete_KhoaHoc](../functions/delete/FN_Delete_KhoaHoc.sql)

### Mô tả
Xóa thông tin khóa học.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `KhoaHoc` đã xóa |

---

## VIII. [FN_Delete_VanBanTuChu](../functions/delete/FN_Delete_VanBanTuChu.sql)

### Mô tả
Xóa thông tin văn bản tự chủ.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `VanBanTuChu` đã xóa |

---

## IX. [FN_Delete_HoiDongTruong](../functions/delete/FN_Delete_HoiDongTruong.sql)

### Mô tả
Xóa thông tin thành viên Hội đồng trường.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `HoiDongTruong` đã xóa |

---

## X. [FN_Delete_BanGiamHieu](../functions/delete/FN_Delete_BanGiamHieu.sql)

### Mô tả
Xóa thông tin thành viên Ban giám hiệu.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `BanGiamHieu` đã xóa |

---

## XI. [FN_Delete_BanKiemSoat](../functions/delete/FN_Delete_BanKiemSoat.sql)

### Mô tả
Xóa thông tin thành viên Ban kiểm soát.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `BanKiemSoat` đã xóa |

---

## XII. [FN_Delete_HoiDongKhoaHocDaoTao](../functions/delete/FN_Delete_HoiDongKhoaHocDaoTao.sql)

### Mô tả
Xóa thông tin thành viên Hội đồng khoa học đào tạo.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `HoiDongKhoaHocDaoTao` đã xóa |

---

## XIII. [FN_Delete_CoDongGopVon](../functions/delete/FN_Delete_CoDongGopVon.sql)

### Mô tả
Xóa thông tin cổ đông góp vốn.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần xóa |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `DELETED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `CoDongGopVon` đã xóa |

---

*Cập nhật lần cuối: 19/01/2026*
