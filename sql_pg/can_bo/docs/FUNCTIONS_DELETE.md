# Functions Delete PostgreSQL - Module Cán bộ

Tài liệu chi tiết về các hàm Delete dữ liệu cho module Cán bộ.

> [!WARNING]
> Cẩn thận khi sử dụng các hàm xóa dữ liệu. Dữ liệu sau khi xóa sẽ không thể khôi phục.

## Tổng quan

| # | Function | Mô tả |
|---|----------|-------|
| 1 | [FN_Delete_CanBo](#i-fn_delete_canbo) | Xóa danh sách đội ngũ |
| 2 | [FN_Delete_DonViCongTac](#ii-fn_delete_donvicongtac) | Xóa danh sách đơn vị công tác/ phòng ban của cán bộ/ giảng viên |
| 3 | [FN_Delete_GiaoVienQPAN](#iii-fn_delete_giaovienqpan) | Xóa giáo viên QPAN |
| 4 | [FN_Delete_GiangVienNuocNgoai](#iv-fn_delete_giangviennuocngoai) | Xóa giảng viên nước ngoài giảng dạy tại Việt Nam |
| 5 | [FN_Delete_LinhVucNghienCuuCanBo](#v-fn_delete_linhvucnghiencuucanbo) | Xóa lĩnh vực nghiên cứu của cán bộ/ giảng viên |
| 6 | [FN_Delete_QuaTrinhCongTac](#vi-fn_delete_quatrinhcongtac) | Xóa quá trình công tác của cán bộ/ giảng viên |
| 7 | [FN_Delete_NganhGiangDay](#vii-fn_delete_nganhgiangday) | Xóa danh sách ngành giảng dạy của cán bộ/ giảng viên |
| 8 | [FN_Delete_TrinhDoTiengDanToc](#viii-fn_delete_trinhdotiengdantoc) | Xóa trình độ tiếng dân tộc |
| 9 | [FN_Delete_DonViThinhGiang](#ix-fn_delete_donvithinhgiang) | Xóa danh sách đơn vị thỉnh giảng của cán bộ/ giảng viên |
| 10 | [FN_Delete_PhuCap](#x-fn_delete_phucap) | Xóa phụ cấp |
| 11 | [FN_Delete_DienBienLuong](#xi-fn_delete_dienbienluong) | Xóa diễn biến lương |
| 12 | [FN_Delete_QuaTrinhDaoTao](#xii-fn_delete_quatrinhdaotao) | Xóa danh sách quá trình đào tạo của cán bộ/ giảng viên |
| 13 | [FN_Delete_BoiDuongTapHuan](#xiii-fn_delete_boiduongtaphuan) | Xóa danh sách khóa bồi dưỡng tập huấn tham gia của cán bộ/ giảng viên |
| 14 | [FN_Delete_HuongDanHocVien](#xiv-fn_delete_huongdanhocvien) | Xóa danh sách cán bộ/ giảng viên hướng dẫn thành công SV/HV/NCS |
| 15 | [FN_Delete_KhenThuongCanBo](#xv-fn_delete_khenthuongcanbo) | Xóa danh hiệu thi đua, giải thưởng, khen thưởng cán bộ/ giảng viên |
| 16 | [FN_Delete_KyLuatCanBo](#xvi-fn_delete_kyluatcanbo) | Xóa danh sách kỷ luật cán bộ/ giảng viên |
| 17 | [FN_Delete_DanhGiaXepLoai](#xvii-fn_delete_danhgiaxeploai) | Xóa đánh giá xếp loại cán bộ, giảng viên |
| 18 | [FN_Delete_HopDongLaoDong](#xviii-fn_delete_hopdonglaodong) | Xóa danh sách hợp đồng |
| 19 | [FN_Delete_HopDongThinhGiang](#xix-fn_delete_hopdongthinhgiang) | Xóa danh sách hợp đồng thỉnh giảng |
| 20 | [FN_Delete_DoiTuongChinhSachCanBo](#xx-fn_delete_doituongchinhsachcanbo) | Xóa đối tượng chính sách |
| 21 | [FN_Delete_ChucDanhKhoaHocCanBo](#xxi-fn_delete_chucdanhkhoahoccanbo) | Xóa chức danh khoa học của cán bộ giảng viên |
| 22 | [FN_Delete_NganhDungTenGiangDay](#xxii-fn_delete_nganhdungtengiangday) | Xóa ngành đứng tên giảng dạy |

---

## I. [FN_Delete_CanBo](../functions/delete/FN_Delete_CanBo.sql)

### Mô tả
Xóa danh sách đội ngũ và toàn bộ dữ liệu liên quan.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## II. [FN_Delete_DonViCongTac](../functions/delete/FN_Delete_DonViCongTac.sql)

### Mô tả
Xóa danh sách đơn vị công tác/ phòng ban của cán bộ/ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## III. [FN_Delete_GiaoVienQPAN](../functions/delete/FN_Delete_GiaoVienQPAN.sql)

### Mô tả
Xóa giáo viên QPAN.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## IV. [FN_Delete_GiangVienNuocNgoai](../functions/delete/FN_Delete_GiangVienNuocNgoai.sql)

### Mô tả
Xóa giảng viên nước ngoài giảng dạy tại Việt Nam.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## V. [FN_Delete_LinhVucNghienCuuCanBo](../functions/delete/FN_Delete_LinhVucNghienCuuCanBo.sql)

### Mô tả
Xóa lĩnh vực nghiên cứu của cán bộ/ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## VI. [FN_Delete_QuaTrinhCongTac](../functions/delete/FN_Delete_QuaTrinhCongTac.sql)

### Mô tả
Xóa quá trình công tác của cán bộ/ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## VII. [FN_Delete_NganhGiangDay](../functions/delete/FN_Delete_NganhGiangDay.sql)

### Mô tả
Xóa danh sách ngành giảng dạy của cán bộ/ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## VIII. [FN_Delete_TrinhDoTiengDanToc](../functions/delete/FN_Delete_TrinhDoTiengDanToc.sql)

### Mô tả
Xóa trình độ tiếng dân tộc.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## IX. [FN_Delete_DonViThinhGiang](../functions/delete/FN_Delete_DonViThinhGiang.sql)

### Mô tả
Xóa danh sách đơn vị thỉnh giảng của cán bộ/ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## X. [FN_Delete_PhuCap](../functions/delete/FN_Delete_PhuCap.sql)

### Mô tả
Xóa phụ cấp.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## XI. [FN_Delete_DienBienLuong](../functions/delete/FN_Delete_DienBienLuong.sql)

### Mô tả
Xóa diễn biến lương.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## XII. [FN_Delete_QuaTrinhDaoTao](../functions/delete/FN_Delete_QuaTrinhDaoTao.sql)

### Mô tả
Xóa danh sách quá trình đào tạo của cán bộ/ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## XIII. [FN_Delete_BoiDuongTapHuan](../functions/delete/FN_Delete_BoiDuongTapHuan.sql)

### Mô tả
Xóa danh sách khóa bồi dưỡng tập huấn tham gia của cán bộ/ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## XIV. [FN_Delete_HuongDanHocVien](../functions/delete/FN_Delete_HuongDanHocVien.sql)

### Mô tả
Xóa danh sách cán bộ/ giảng viên hướng dẫn thành công SV/HV/NCS.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## XV. [FN_Delete_KhenThuongCanBo](../functions/delete/FN_Delete_KhenThuongCanBo.sql)

### Mô tả
Xóa danh hiệu thi đua, giải thưởng, khen thưởng cán bộ/ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## XVI. [FN_Delete_KyLuatCanBo](../functions/delete/FN_Delete_KyLuatCanBo.sql)

### Mô tả
Xóa danh sách kỷ luật cán bộ/ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## XVII. [FN_Delete_DanhGiaXepLoai](../functions/delete/FN_Delete_DanhGiaXepLoai.sql)

### Mô tả
Xóa đánh giá xếp loại cán bộ, giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## XVIII. [FN_Delete_HopDongLaoDong](../functions/delete/FN_Delete_HopDongLaoDong.sql)

### Mô tả
Xóa danh sách hợp đồng.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## XIX. [FN_Delete_HopDongThinhGiang](../functions/delete/FN_Delete_HopDongThinhGiang.sql)

### Mô tả
Xóa danh sách hợp đồng thỉnh giảng.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## XX. [FN_Delete_DoiTuongChinhSachCanBo](../functions/delete/FN_Delete_DoiTuongChinhSachCanBo.sql)

### Mô tả
Xóa đối tượng chính sách.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## XXI. [FN_Delete_ChucDanhKhoaHocCanBo](../functions/delete/FN_Delete_ChucDanhKhoaHocCanBo.sql)

### Mô tả
Xóa chức danh khoa học của cán bộ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## XXII. [FN_Delete_NganhDungTenGiangDay](../functions/delete/FN_Delete_NganhDungTenGiangDay.sql)

### Mô tả
Xóa ngành đứng tên giảng dạy.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---
*Cập nhật lần cuối: 17/01/2026*
