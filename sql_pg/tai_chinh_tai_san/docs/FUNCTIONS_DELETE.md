# Functions Delete PostgreSQL - Module Tài chính Tài sản

Tài liệu chi tiết về các hàm Delete dữ liệu cho module Tài chính Tài sản.
Các hàm Delete chủ yếu yêu cầu ID của bản ghi cần xóa.

## Tổng quan

| # | Function | Mô tả |
|---|----------|-------|
| 1 | [FN_Delete_TaiSanDonVi](#i-fn_delete_taisandonvi) | Xóa tài sản đơn vị |
| 2 | [FN_Delete_ChiTietTaiSanDonVi](#ii-fn_delete_chitiettaisandonvi) | Xóa chi tiết tài sản đơn vị |
| 3 | [FN_Delete_LoaiThuChi](#iii-fn_delete_loaithuchi) | Xóa loại thu chi |
| 4 | [FN_Delete_ChiTietThuChi](#iv-fn_delete_chitietthuchi) | Xóa chi tiết khoản thu chi |
| 5 | [FN_Delete_HoatDongTaiChinh](#v-fn_delete_hoatdongtaichinh) | Xóa hoạt động tài chính |
| 6 | [FN_Delete_KhoanNopNganSach](#vi-fn_delete_khoannopngansach) | Xóa khoản nộp ngân sách |
| 7 | [FN_Delete_KhoanTrichLapQuy](#vii-fn_delete_khoantrichlapquy) | Xóa khoản trích lập quỹ |

---

## I. [FN_Delete_TaiSanDonVi](../functions/delete/FN_Delete_TaiSanDonVi.sql)

### Mô tả

Xóa loại tài sản đơn vị theo ID.

### Tham số

| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| `p_ID` | INT | Có | ID bản ghi tài sản đơn vị |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `DELETED`, `NOT_FOUND` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi đã xóa |

---

## II. [FN_Delete_ChiTietTaiSanDonVi](../functions/delete/FN_Delete_ChiTietTaiSanDonVi.sql)

### Mô tả

Xóa chi tiết tài sản đơn vị theo ID.

### Tham số

| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| `p_ID` | INT | Có | ID bản ghi chi tiết tài sản đơn vị |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `DELETED`, `NOT_FOUND` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi đã xóa |

---

## III. [FN_Delete_LoaiThuChi](../functions/delete/FN_Delete_LoaiThuChi.sql)

### Mô tả

Xóa loại thu chi theo ID.

### Tham số

| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| `p_ID` | INT | Có | ID bản ghi loại thu chi |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `DELETED`, `NOT_FOUND` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi đã xóa |

---

## IV. [FN_Delete_ChiTietThuChi](../functions/delete/FN_Delete_ChiTietThuChi.sql)

### Mô tả

Xóa chi tiết khoản thu chi theo ID.

### Tham số

| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| `p_ID` | INT | Có | ID bản ghi chi tiết thu chi |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `DELETED`, `NOT_FOUND` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi đã xóa |

---

## V. [FN_Delete_HoatDongTaiChinh](../functions/delete/FN_Delete_HoatDongTaiChinh.sql)

### Mô tả

Xóa hoạt động tài chính theo ID.

### Tham số

| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| `p_ID` | INT | Có | ID bản ghi hoạt động tài chính |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `DELETED`, `NOT_FOUND` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi đã xóa |

---

## VI. [FN_Delete_KhoanNopNganSach](../functions/delete/FN_Delete_KhoanNopNganSach.sql)

### Mô tả

Xóa khoản nộp ngân sách theo ID.

### Tham số

| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| `p_ID` | INT | Có | ID bản ghi khoản nộp ngân sách |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `DELETED`, `NOT_FOUND` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi đã xóa |

---

## VII. [FN_Delete_KhoanTrichLapQuy](../functions/delete/FN_Delete_KhoanTrichLapQuy.sql)

### Mô tả

Xóa khoản trích lập quỹ theo ID.

### Tham số

| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| `p_ID` | INT | Có | ID bản ghi khoản trích lập quỹ |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `DELETED`, `NOT_FOUND` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi đã xóa |
