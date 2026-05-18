# Functions Delete PostgreSQL - Module Cơ sở vật chất

Tài liệu chi tiết về các hàm Delete dữ liệu cho module Cơ sở vật chất.
Các hàm Delete chủ yếu yêu cầu ID của bản ghi cần xóa.

## Tổng quan

| # | Function | Sheet | Mô tả |
|---|----------|-------|-------|
| 1 | [FN_Delete_DatDai](#i-fn_delete_datdai) | DATDAI | Xóa thông tin đất đai |
| 2 | [FN_Delete_ToaNha](#ii-fn_delete_toanha) | TOANHA | Xóa danh sách tòa nhà |
| 3 | [FN_Delete_PhongHocGiangDuongHoiTruong](#iii-fn_delete_phonghocgiangduonghoitruong) | PHGDHT | Xóa phòng học, giảng đường, hội trường |
| 4 | [FN_Delete_KyTucXa](#iv-fn_delete_kytucxa) | KTX | Xóa ký túc xá |
| 5 | [FN_Delete_CongTrinhCoSoVatChat](#v-fn_delete_congtrinhcosovatchat) | CTK | Xóa công trình cơ sở vật chất |
| 6 | [FN_Delete_PhongThiNghiem](#vi-fn_delete_phongthinghiem) | PTN | Xóa phòng thí nghiệm |
| 7 | [FN_Delete_PhongXuongThucHanh](#vii-fn_delete_phongxuongthuchanh) | XTH | Xóa phòng/xưởng thực hành |
| 8 | [FN_Delete_ThietBiPhongThiNghiemThucHanh](#viii-fn_delete_thietbiphongthinghiemthuchanh) | TBIPTN | Xóa thiết bị phòng thí nghiệm/thực hành |
| 9 | [FN_Delete_ThuVienTrungTamHocLieu](#ix-fn_delete_thuvientrungtamhoclieu) | THUVIEN | Xóa thư viện trung tâm học liệu |

---

## I. [FN_Delete_DatDai](../functions/delete/FN_Delete_DatDai.sql)

### Mô tả

Hàm xóa thông tin đất đai theo ID.

### Tham số

| # | Tham số | Kiểu | Bắt buộc | Mô tả |
|---|---------|------|----------|-------|
| 1 | `p_ID` | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `DELETED`, `NOT_FOUND` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi `DatDai` |

---

## II. [FN_Delete_ToaNha](../functions/delete/FN_Delete_ToaNha.sql)

### Mô tả

Hàm xóa thông tin tòa nhà theo ID.

### Tham số

| # | Tham số | Kiểu | Bắt buộc | Mô tả |
|---|---------|------|----------|-------|
| 1 | `p_ID` | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `DELETED`, `NOT_FOUND` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi `ToaNha` |

---

## III. [FN_Delete_PhongHocGiangDuongHoiTruong](../functions/delete/FN_Delete_PhongHocGiangDuongHoiTruong.sql)

### Mô tả

Hàm xóa thông tin phòng học, giảng đường, hội trường theo ID.

### Tham số

| # | Tham số | Kiểu | Bắt buộc | Mô tả |
|---|---------|------|----------|-------|
| 1 | `p_ID` | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `DELETED`, `NOT_FOUND` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi `PhongHocGiangDuongHoiTruong` |

---

## IV. [FN_Delete_KyTucXa](../functions/delete/FN_Delete_KyTucXa.sql)

### Mô tả

Hàm xóa thông tin ký túc xá theo ID.

### Tham số

| # | Tham số | Kiểu | Bắt buộc | Mô tả |
|---|---------|------|----------|-------|
| 1 | `p_ID` | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `DELETED`, `NOT_FOUND` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi `KyTucXa` |

---

## V. [FN_Delete_CongTrinhCoSoVatChat](../functions/delete/FN_Delete_CongTrinhCoSoVatChat.sql)

### Mô tả

Hàm xóa thông tin công trình cơ sở vật chất theo ID.

### Tham số

| # | Tham số | Kiểu | Bắt buộc | Mô tả |
|---|---------|------|----------|-------|
| 1 | `p_ID` | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `DELETED`, `NOT_FOUND` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi `CongTrinhCoSoVatChat` |

---

## VI. [FN_Delete_PhongThiNghiem](../functions/delete/FN_Delete_PhongThiNghiem.sql)

### Mô tả

Hàm xóa thông tin phòng thí nghiệm theo ID.

### Tham số

| # | Tham số | Kiểu | Bắt buộc | Mô tả |
|---|---------|------|----------|-------|
| 1 | `p_ID` | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `DELETED`, `NOT_FOUND` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi `PhongThiNghiem` |

---

## VII. [FN_Delete_PhongXuongThucHanh](../functions/delete/FN_Delete_PhongXuongThucHanh.sql)

### Mô tả

Hàm xóa thông tin phòng/xưởng thực hành theo ID.

### Tham số

| # | Tham số | Kiểu | Bắt buộc | Mô tả |
|---|---------|------|----------|-------|
| 1 | `p_ID` | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `DELETED`, `NOT_FOUND` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi `PhongXuongThucHanh` |

---

## VIII. [FN_Delete_ThietBiPhongThiNghiemThucHanh](../functions/delete/FN_Delete_ThietBiPhongThiNghiemThucHanh.sql)

### Mô tả

Hàm xóa thông tin thiết bị phòng thí nghiệm/thực hành theo ID.

### Tham số

| # | Tham số | Kiểu | Bắt buộc | Mô tả |
|---|---------|------|----------|-------|
| 1 | `p_ID` | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `DELETED`, `NOT_FOUND` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi `ThietBiPhongThiNghiemThucHanh` |

---

## IX. [FN_Delete_ThuVienTrungTamHocLieu](../functions/delete/FN_Delete_ThuVienTrungTamHocLieu.sql)

### Mô tả

Hàm xóa thông tin thư viện trung tâm học liệu theo ID.

### Tham số

| # | Tham số | Kiểu | Bắt buộc | Mô tả |
|---|---------|------|----------|-------|
| 1 | `p_ID` | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `DELETED`, `NOT_FOUND` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi `ThuVienTrungTamHocLieu` |

---
*Cập nhật lần cuối: 19/01/2026*