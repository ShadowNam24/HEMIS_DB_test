# Functions Update PostgreSQL - Module Tài chính Tài sản

Tài liệu chi tiết về các hàm Update dữ liệu cho module Tài chính Tài sản.
Các hàm Update thường yêu cầu ID của bản ghi cần cập nhật và các tham số tùy chọn tương ứng với các trường dữ liệu. Nếu tham số được truyền vào là `NULL` (hoặc rỗng đối với chuỗi), giá trị cũ trong cơ sở dữ liệu sẽ được giữ nguyên (không thay đổi).

## Tổng quan

| # | Function | Mô tả |
|---|----------|-------|
| 1 | [FN_Update_TaiSanDonVi](#i-fn_update_taisandonvi) | Cập nhật tài sản đơn vị |
| 2 | [FN_Update_ChiTietTaiSanDonVi](#ii-fn_update_chitiettaisandonvi) | Cập nhật chi tiết tài sản |
| 3 | [FN_Update_LoaiThuChi](#iii-fn_update_loaithuchi) | Cập nhật loại thu chi |
| 4 | [FN_Update_ChiTietThuChi](#iv-fn_update_chitietthuchi) | Cập nhật chi tiết khoản thu chi |
| 5 | [FN_Update_HoatDongTaiChinh](#v-fn_update_hoatdongtaichinh) | Cập nhật hoạt động tài chính |
| 6 | [FN_Update_KhoanNopNganSach](#vi-fn_update_khoannopngansach) | Cập nhật khoản nộp ngân sách |
| 7 | [FN_Update_KhoanTrichLapQuy](#vii-fn_update_khoantrichlapquy) | Cập nhật khoản trích lập quỹ |

---

## I. [FN_Update_TaiSanDonVi](../functions/update/FN_Update_TaiSanDonVi.sql)

### Mô tả

Cập nhật thông tin tài sản đơn vị.

### Tham số

| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| `p_ID` | INT | Có | ID bản ghi tài sản đơn vị |
| `p_TenLoaiTaiSan` | VARCHAR(500) | Không | Tên loại tài sản |
| `p_MoTa` | TEXT | Không | Mô tả loại tài sản |
| `p_NamTaiChinh` | INT | Không | Năm tài chính |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `UPDATED`, `NOT_FOUND` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi đã cập nhật |

---

## II. [FN_Update_ChiTietTaiSanDonVi](../functions/update/FN_Update_ChiTietTaiSanDonVi.sql)

### Mô tả

Cập nhật chi tiết tài sản đơn vị.

### Tham số

| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| `p_ID` | INT | Có | | ID bản ghi chi tiết tài sản |
| `p_TenTaiSan` | VARCHAR(500) | Không | | Tên tài sản |
| `p_NguyenGia` | DECIMAL(18,2) | Không | | Giá nguyên bản |
| `p_MaTinhTrang` | VARCHAR(10) | Không | [`DM_TinhTrangThietBi(Ma)`](../../danh_muc/tables/DM_TinhTrangThietBi.sql) | Mã tình trạng thiết bị |
| `p_MaChuSoHuu` | VARCHAR(10) | Không | [`DM_ChuSoHuu(Ma)`](../../danh_muc/tables/DM_ChuSoHuu.sql) | Mã chủ sở hữu |
| `p_MaTrangThaiSuDung` | INT | Không | [`DM_TrangThaiSuDung(Ma)`](../../danh_muc/tables/DM_TrangThaiSuDung.sql) | Mã trạng thái sử dụng |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `UPDATED`, `NOT_FOUND` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi đã cập nhật |

---

## III. [FN_Update_LoaiThuChi](../functions/update/FN_Update_LoaiThuChi.sql)

### Mô tả

Cập nhật loại thu chi.

### Tham số

| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| `p_ID` | INT | Có | | ID bản ghi loại thu chi |
| `p_MaPhanLoai` | INT | Không | [`DM_PhanLoaiThu(Ma)`](../../danh_muc/tables/DM_PhanLoaiThu.sql) | Mã phân loại thu |
| `p_TenLoaiThuChi` | VARCHAR(500) | Không | | Tên loại thu chi |
| `p_MoTa` | TEXT | Không | | Mô tả loại thu chi |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `UPDATED`, `NOT_FOUND` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi đã cập nhật |

---

## IV. [FN_Update_ChiTietThuChi](../functions/update/FN_Update_ChiTietThuChi.sql)

### Mô tả

Cập nhật chi tiết khoản thu chi.

### Tham số

| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| `p_ID` | INT | Có | | ID bản ghi chi tiết thu chi |
| `p_TenKhoanThuChi` | VARCHAR(500) | Không | | Tên khoản thu chi |
| `p_SoTien` | DECIMAL(18,2) | Không | | Số tiền |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `UPDATED`, `NOT_FOUND` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi đã cập nhật |

---

## V. [FN_Update_HoatDongTaiChinh](../functions/update/FN_Update_HoatDongTaiChinh.sql)

### Mô tả

Cập nhật hoạt động tài chính.

### Tham số

| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| `p_ID` | INT | Có | ID bản ghi hoạt động tài chính |
| `p_KinhPhi` | DECIMAL(18,2) | Không | Kinh phí(VNĐ) |
| `p_NoiDung` | TEXT | Không | Nội dung hoạt động |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `UPDATED`, `NOT_FOUND` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi đã cập nhật |

---

## VI. [FN_Update_KhoanNopNganSach](../functions/update/FN_Update_KhoanNopNganSach.sql)

### Mô tả

Cập nhật khoản nộp ngân sách.

### Tham số

| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| `p_ID` | INT | Có | ID bản ghi khoản nộp ngân sách |
| `p_TenKhoanNopNganSach` | VARCHAR(500) | Không | Tên khoản nộp ngân sách |
| `p_SoTien` | DECIMAL(18,2) | Không | Số tiền nộp |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `UPDATED`, `NOT_FOUND` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi đã cập nhật |

---

## VII. [FN_Update_KhoanTrichLapQuy](../functions/update/FN_Update_KhoanTrichLapQuy.sql)

### Mô tả

Cập nhật khoản trích lập quỹ.

### Tham số

| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| `p_ID` | INT | Có | ID bản ghi khoản trích lập quỹ |
| `p_TenKhoanTrichLapQuy` | VARCHAR(500) | Không | Tên khoản trích lập quỹ |
| `p_SoTien` | DECIMAL(18,2) | Không | Số tiền trích lập |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `UPDATED`, `NOT_FOUND` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi đã cập nhật |
