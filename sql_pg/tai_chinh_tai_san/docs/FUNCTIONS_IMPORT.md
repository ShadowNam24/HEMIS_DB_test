# Functions Import PostgreSQL - Module Tài chính Tài sản

Tài liệu chi tiết về các hàm Import dữ liệu cho module Tài chính Tài sản.

## Tổng quan

| # | Function | Mô tả |
|---|----------|-------|
| 1 | [FN_Import_TaiSanDonVi](#i-fn_import_taisandonvi) | Import tài sản đơn vị |
| 2 | [FN_Import_ChiTietTaiSanDonVi](#ii-fn_import_chitiettaisandonvi) | Import chi tiết tài sản đơn vị |
| 3 | [FN_Import_LoaiThuChi](#iii-fn_import_loaithuchi) | Import danh sách loại thu chi |
| 4 | [FN_Import_ChiTietThuChi](#iv-fn_import_chitietthuchi) | Import chi tiết khoản thu chi |
| 5 | [FN_Import_HoatDongTaiChinh](#v-fn_import_hoatdongtaichinh) | Import hoạt động tài chính |
| 6 | [FN_Import_KhoanNopNganSach](#vi-fn_import_khoannopngansach) | Import khoản nộp ngân sách |
| 7 | [FN_Import_KhoanTrichLapQuy](#vii-fn_import_khoantrichlapquy) | Import khoản trích lập quỹ |

---

## I. [FN_Import_TaiSanDonVi](../functions/import/FN_Import_TaiSanDonVi.sql)

### Mô tả

Import danh sách loại tài sản của đơn vị.

### Tham số

| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| `p_MaLoaiTaiSan` | VARCHAR(50) | Có | Mã loại tài sản |
| `p_TenLoaiTaiSan` | VARCHAR(500) | Có | Tên loại tài sản |
| `p_NamTaiChinh` | INT | Có | Năm tài chính |
| `p_MoTa` | TEXT | Không | Mô tả loại tài sản |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | Trạng thái: `INSERTED`, `UPDATED` hoặc `ERROR|...` |
| `ID` | INT | ID của bản ghi |

---

## II. [FN_Import_ChiTietTaiSanDonVi](../functions/import/FN_Import_ChiTietTaiSanDonVi.sql)

### Mô tả

Import chi tiết từng tài sản trong loại tài sản.

### Tham số

| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| `p_MaLoaiTaiSan` | VARCHAR(50) | Có | [`TaiSanDonVi(MaLoaiTaiSan)`](../tables/TaiSanDonVi.sql) | Mã loại tài sản |
| `p_MaTaiSan` | VARCHAR(50) | Có | | Mã tài sản |
| `p_TenTaiSan` | VARCHAR(500) | Có | | Tên tài sản |
| `p_MaTinhTrang` | VARCHAR(10) | Có | [`DM_TinhTrangThietBi(Ma)`](../../danh_muc/tables/DM_TinhTrangThietBi.sql) | Mã tình trạng thiết bị |
| `p_NguyenGia` | DECIMAL(18,2) | Không | | Giá nguyên bản |
| `p_MaChuSoHuu` | VARCHAR(10) | Không | [`DM_ChuSoHuu(Ma)`](../../danh_muc/tables/DM_ChuSoHuu.sql) | Mã chủ sở hữu |
| `p_MaTrangThaiSuDung` | INT | Không | [`DM_TrangThaiSuDung(Ma)`](../../danh_muc/tables/DM_TrangThaiSuDung.sql) | Mã trạng thái sử dụng |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi chi tiết tài sản |

---

## III. [FN_Import_LoaiThuChi](../functions/import/FN_Import_LoaiThuChi.sql)

### Mô tả

Import danh sách loại thu chi của đơn vị. Hàm validate mã phân loại từ danh mục.

### Tham số

| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| `p_MaLoaiThuChi` | VARCHAR(50) | Có | | Mã loại thu chi |
| `p_MaPhanLoai` | INT | Có | [`DM_PhanLoaiThu(Ma)`](../../danh_muc/tables/DM_PhanLoaiThu.sql) | Mã phân loại thu |
| `p_TenLoaiThuChi` | VARCHAR(500) | Có | | Tên loại thu chi |
| `p_MoTa` | TEXT | Có | | Mô tả loại thu chi |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi loại thu chi |

---

## IV. [FN_Import_ChiTietThuChi](../functions/import/FN_Import_ChiTietThuChi.sql)

### Mô tả

Import chi tiết khoản thu chi theo năm tài chính. Yêu cầu loại thu chi phải tồn tại.

### Tham số

| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| `p_MaLoaiThuChi` | VARCHAR(50) | Có | [`LoaiThuChi(MaLoaiThuChi)`](../tables/LoaiThuChi.sql) | Mã loại thu chi |
| `p_TenKhoanThuChi` | VARCHAR(500) | Có | | Tên khoản thu chi |
| `p_NamTaiChinh` | INT | Có | | Năm tài chính |
| `p_SoTien` | DECIMAL(18,2) | Có | | Số tiền |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi chi tiết thu chi |

---

## V. [FN_Import_HoatDongTaiChinh](../functions/import/FN_Import_HoatDongTaiChinh.sql)

### Mô tả

Import thông tin hoạt động tài chính theo năm. Hàm validate mã hoạt động từ danh mục.

### Tham số

| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| `p_MaHoatDongTaiChinh` | INT | Có | [`DM_HoatDongTaiChinh(Ma)`](../../danh_muc/tables/DM_HoatDongTaiChinh.sql) | Mã hoạt động tài chính |
| `p_NamTaiChinh` | INT | Có | | Năm tài chính |
| `p_KinhPhi` | DECIMAL(18,2) | Không | | Kinh phí(VNĐ) |
| `p_NoiDung` | TEXT | Không | | Nội dung hoạt động |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi hoạt động tài chính |

---

## VI. [FN_Import_KhoanNopNganSach](../functions/import/FN_Import_KhoanNopNganSach.sql)

### Mô tả

Import các khoản nộp ngân sách theo năm tài chính.

### Tham số

| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| `p_MaKhoanNop` | VARCHAR(50) | Có | Mã khoản nộp |
| `p_TenKhoanNopNganSach` | VARCHAR(500) | Có | Tên khoản nộp ngân sách |
| `p_SoTien` | DECIMAL(18,2) | Có | Số tiền nộp |
| `p_NamTaiChinh` | INT | Có | Năm tài chính |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi khoản nộp ngân sách |

---

## VII. [FN_Import_KhoanTrichLapQuy](../functions/import/FN_Import_KhoanTrichLapQuy.sql)

### Mô tả

Import các khoản trích lập quỹ theo năm tài chính.

### Tham số

| Tham số | Kiểu | Bắt buộc | Mô tả |
|---------|------|----------|-------|
| `p_MaKhoanTrichLap` | VARCHAR(50) | Có | Mã khoản trích lập |
| `p_TenKhoanTrichLapQuy` | VARCHAR(500) | Có | Tên khoản trích lập quỹ |
| `p_NamTaiChinh` | INT | Có | Năm tài chính |
| `p_SoTien` | DECIMAL(18,2) | Có | Số tiền trích lập |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi khoản trích lập quỹ |
