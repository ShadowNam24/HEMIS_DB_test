# Functions DELETE PostgreSQL - Module Hợp tác quốc tế

Tài liệu này mô tả chi tiết tất cả các hàm xóa dữ liệu (Delete) trong module Hợp tác quốc tế. Các hàm Delete yêu cầu ID của bản ghi cần xóa và trả về kết quả xóa (DELETED, NOT_FOUND hoặc ERROR).

> [!CAUTION]
> Hàm `FN_Delete_ToChucHopTacQuocTe`, `FN_Delete_DoanCongTac` sẽ xóa toàn bộ dữ liệu liên quan đến tổ chức hợp tác quốc tế (CASCADE DELETE). Các hàm xóa khác chỉ xóa bản ghi được chỉ định.

## Tổng quan

| # | Hàm | Mô tả |
|---|-----|-------|
| 1 | [FN_Delete_ToChucHopTacQuocTe](#i-fn_delete_tochuchoptacquocte) | Xóa tổ chức hợp tác quốc tế và dữ liệu liên quan |
| 2 | [FN_Delete_ThongTinHopTacVoiToChuc](#ii-fn_delete_thongtinhoptacvoitochuc) | Xóa thông tin hợp tác với tổ chức |
| 3 | [FN_Delete_DoanCongTac](#iii-fn_delete_doancongtac) | Xóa đoàn công tác và thành phần đoàn công tác liên quan |
| 4 | [FN_Delete_ThanhPhanDoanCongTac](#iv-fn_delete_thanhphandoancongtac) | Xóa thành phần tham gia đoàn công tác |
| 5 | [FN_Delete_LuuHocSinh](#v-fn_delete_luuhocsinh) | Xóa lưu học sinh |
| 6 | [FN_Delete_GiangVienDuocCuDiDaoTao](#vi-fn_delete_giangvienduoccudidaotao) | Xóa giảng viên được cử đi đào tạo |
| 7 | [FN_Delete_GiangVienDuocCuDiGiangDayNCKH](#vii-fn_delete_giangvienduoccudigiangdaynckh) | Xóa giảng viên được cử đi giảng dạy/NCKH |
| 8 | [FN_Delete_HoiThaoHoiNghi](#viii-fn_delete_hoithaohoinghi) | Xóa hội thảo/hội nghị |
| 9 | [FN_Delete_ThoaThuanHopTacQuocTe](#ix-fn_delete_thoathuanhoptacquocte) | Xóa thỏa thuận hợp tác quốc tế |
| 10 | [FN_Delete_DeAnDuAnChuongTrinh](#x-fn_delete_deanduanchuongtrinh) | Xóa đề án/dự án/chương trình |

---

## I. [FN_Delete_ToChucHopTacQuocTe](../functions/delete/FN_Delete_ToChucHopTacQuocTe.sql)

### Mô tả

Xóa tổ chức hợp tác quốc tế theo ID. Khi xóa tổ chức, hàm cũng xóa tất cả thông tin hợp tác liên quan trong bảng `ThongTinHopTacVoiToChuc`.

### Tham số

| Tham số | Kiểu | Bắt buộc | Mô tả |
| ------- | ---- | -------- | ----- |
| p_ID | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| Result | VARCHAR | 'DELETED' = xóa thành công, 'NOT_FOUND' = không tìm thấy, 'ERROR\|...' = lỗi |
| ID | INT | ID bản ghi bị xóa |

## II. [FN_Delete_ThongTinHopTacVoiToChuc](../functions/delete/FN_Delete_ThongTinHopTacVoiToChuc.sql)

### Mô tả

Xóa thông tin hợp tác chi tiết với tổ chức theo ID.

### Tham số

| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| p_ID | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| Result | VARCHAR | 'DELETED', 'NOT_FOUND', 'ERROR\|...' |
| ID | INT | ID bản ghi bị xóa |

---

## III. [FN_Delete_DoanCongTac](../functions/delete/FN_Delete_DoanCongTac.sql)

### Mô tả

Xóa đoàn công tác theo ID. Khi xóa đoàn, hàm cũng xóa tất cả thành phần tham gia trong bảng `ThanhPhanDoanCongTac`.

### Tham số

| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| p_ID | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| Result | VARCHAR | 'DELETED', 'NOT_FOUND', 'ERROR\|...' |
| ID | INT | ID bản ghi bị xóa |

---

## IV. [FN_Delete_ThanhPhanDoanCongTac](../functions/delete/FN_Delete_ThanhPhanDoanCongTac.sql)

### Mô tả

Xóa thành phần tham gia đoàn công tác theo ID.

### Tham số

| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| p_ID | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| Result | VARCHAR | 'DELETED', 'NOT_FOUND', 'ERROR\|...' |
| ID | INT | ID bản ghi bị xóa |

---

## V. [FN_Delete_LuuHocSinh](../functions/delete/FN_Delete_LuuHocSinh.sql)

### Mô tả

Xóa bản ghi lưu học sinh theo ID.

### Tham số

| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| p_ID | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| Result | VARCHAR | 'DELETED', 'NOT_FOUND', 'ERROR\|...' |
| ID | INT | ID bản ghi bị xóa |

---

## VI. [FN_Delete_GiangVienDuocCuDiDaoTao](../functions/delete/FN_Delete_GiangVienDuocCuDiDaoTao.sql)

### Mô tả

Xóa bản ghi giảng viên đi đào tạo theo ID.

### Tham số

| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| p_ID | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| Result | VARCHAR | 'DELETED', 'NOT_FOUND', 'ERROR\|...' |
| ID | INT | ID bản ghi bị xóa |

---

## VII. [FN_Delete_GiangVienDuocCuDiGiangDayNCKH](../functions/delete/FN_Delete_GiangVienDuocCuDiGiangDayNCKH.sql)

### Mô tả

Xóa bản ghi giảng viên đi giảng dạy/NCKH theo ID.

### Tham số

| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| p_ID | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| Result | VARCHAR | 'DELETED', 'NOT_FOUND', 'ERROR\|...' |
| ID | INT | ID bản ghi bị xóa |

---

## VIII. [FN_Delete_HoiThaoHoiNghi](../functions/delete/FN_Delete_HoiThaoHoiNghi.sql)

### Mô tả

Xóa hội thảo/hội nghị theo ID.

### Tham số

| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| p_ID | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| Result | VARCHAR | 'DELETED', 'NOT_FOUND', 'ERROR\|...' |
| ID | INT | ID bản ghi bị xóa |

---

## IX. [FN_Delete_ThoaThuanHopTacQuocTe](../functions/delete/FN_Delete_ThoaThuanHopTacQuocTe.sql)

### Mô tả

Xóa thỏa thuận hợp tác quốc tế theo ID.

### Tham số

| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| p_ID | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| Result | VARCHAR | 'DELETED', 'NOT_FOUND', 'ERROR\|...' |
| ID | INT | ID bản ghi bị xóa |

---

## X. [FN_Delete_DeAnDuAnChuongTrinh](../functions/delete/FN_Delete_DeAnDuAnChuongTrinh.sql)

### Mô tả

Xóa đề án/dự án/chương trình hợp tác theo ID.

### Tham số

| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| p_ID | INT | Có | ID bản ghi cần xóa |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| Result | VARCHAR | 'DELETED', 'NOT_FOUND', 'ERROR\|...' |
| ID | INT | ID bản ghi bị xóa |
