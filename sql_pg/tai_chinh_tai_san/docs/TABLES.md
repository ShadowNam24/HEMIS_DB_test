# Tables PostgreSQL - Module Tài chính Tài sản

Tài liệu mô tả chi tiết 7 bảng PostgreSQL trong module Tài chính Tài sản.

> [!NOTE]
> Tất cả các bảng đều có khóa chính là `ID` (SERIAL) và các trường audit `CreatedAt`, `UpdatedAt`.

---

## Tổng quan Tables

| # | Bảng | Mô tả |
|---|------|-------|
| 1 | [TaiSanDonVi](#i-taisandonvi) | Tài sản đơn vị |
| 2 | [ChiTietTaiSanDonVi](#ii-chitiettaisandonvi) | Chi tiết tài sản đơn vị |
| 3 | [LoaiThuChi](#iii-loaithuchi) | Loại thu chi |
| 4 | [ChiTietThuChi](#iv-chitietthuchi) | Chi tiết khoản thu chi |
| 5 | [HoatDongTaiChinh](#v-hoatdongtaichinh) | Hoạt động tài chính |
| 6 | [KhoanNopNganSach](#vi-khoannopngansach) | Khoản nộp ngân sách |
| 7 | [KhoanTrichLapQuy](#vii-khoantrichlapquy) | Khoản trích lập quỹ |

---

## I. [TaiSanDonVi](../tables/TaiSanDonVi.sql)

Lưu trữ danh sách các loại tài sản của đơn vị theo năm tài chính.

### Cấu trúc

| Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|-----|------|-----------|------------|-------|
| **ID** | SERIAL | **PK** | | ID tự tăng |
| MaLoaiTaiSan | VARCHAR(50) | NOT NULL, UNIQUE | | Mã loại tài sản |
| TenLoaiTaiSan | VARCHAR(500) | NOT NULL | | Tên loại tài sản |
| NamTaiChinh | INT | NOT NULL | | Năm tài chính |
| MoTa | TEXT | | | Mô tả loại tài sản |

### Indexes

- `IX_TaiSanDonVi_MaLoaiTaiSan`
- `IX_TaiSanDonVi_NamTaiChinh`

---

## II. [ChiTietTaiSanDonVi](../tables/ChiTietTaiSanDonVi.sql)

Lưu trữ chi tiết từng tài sản trong mỗi loại tài sản.

### Cấu trúc

| Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|-----|------|-----------|------------|-------|
| **ID** | SERIAL | **PK** | | ID tự tăng |
| MaLoaiTaiSan | VARCHAR(50) | NOT NULL | [`TaiSanDonVi(MaLoaiTaiSan)`](../tables/TaiSanDonVi.sql) | Mã loại tài sản |
| MaTaiSan | VARCHAR(50) | NOT NULL | | Mã tài sản |
| TenTaiSan | VARCHAR(500) | NOT NULL | | Tên tài sản |
| NguyenGia | DECIMAL(18,2) | | | Nguyên giá |
| MaTinhTrang | VARCHAR(10) | NOT NULL | [`DM_TinhTrangThietBi(Ma)`](../../danh_muc/tables/DM_TinhTrangThietBi.sql) | Mã tình trạng thiết bị |
| MaChuSoHuu | VARCHAR(10) | | [`DM_ChuSoHuu(Ma)`](../../danh_muc/tables/DM_ChuSoHuu.sql) | Mã chủ sở hữu |
| MaTrangThaiSuDung | INT | | [`DM_TrangThaiSuDung(Ma)`](../../danh_muc/tables/DM_TrangThaiSuDung.sql) | Mã trạng thái sử dụng |

### Indexes

- `IX_ChiTietTaiSanDonVi_MaLoaiTaiSan`
- `IX_ChiTietTaiSanDonVi_MaTaiSan`
- `IX_ChiTietTaiSanDonVi_MaTinhTrang`

---

## III. [LoaiThuChi](../tables/LoaiThuChi.sql)

Lưu trữ danh sách các loại thu chi của đơn vị.

### Cấu trúc

| Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|-----|------|-----------|------------|-------|
| **ID** | SERIAL | **PK** | | ID tự tăng |
| MaLoaiThuChi | VARCHAR(50) | NOT NULL, UNIQUE | | Mã loại thu chi |
| MaPhanLoai | INT | NOT NULL | [`DM_PhanLoaiThu(Ma)`](../../danh_muc/tables/DM_PhanLoaiThu.sql) | Mã phân loại thu |
| TenLoaiThuChi | VARCHAR(500) | NOT NULL | | Tên loại thu chi |
| MoTa | TEXT | NOT NULL | | Mô tả loại thu chi |

### Indexes

- `IX_LoaiThuChi_MaLoaiThuChi`
- `IX_LoaiThuChi_MaPhanLoai`

---

## IV. [ChiTietThuChi](../tables/ChiTietThuChi.sql)

Lưu trữ chi tiết các khoản thu chi theo năm tài chính.

### Cấu trúc

| Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|-----|------|-----------|------------|-------|
| **ID** | SERIAL | **PK** | | ID tự tăng |
| MaLoaiThuChi | VARCHAR(50) | NOT NULL | [`LoaiThuChi(MaLoaiThuChi)`](../tables/LoaiThuChi.sql) | Mã loại thu chi |
| TenKhoanThuChi | VARCHAR(500) | NOT NULL | | Tên khoản thu chi |
| NamTaiChinh | INT | NOT NULL | | Năm tài chính |
| SoTien | DECIMAL(18,2) | NOT NULL | | Số tiền |

### Indexes

- `IX_ChiTietThuChi_MaLoaiThuChi`
- `IX_ChiTietThuChi_NamTaiChinh`

---

## V. [HoatDongTaiChinh](../tables/HoatDongTaiChinh.sql)

Lưu trữ thông tin hoạt động tài chính theo năm.

### Cấu trúc

| Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|-----|------|-----------|------------|-------|
| **ID** | SERIAL | **PK** | | ID tự tăng |
| MaHoatDongTaiChinh | INT | NOT NULL | [`DM_HoatDongTaiChinh(Ma)`](../../danh_muc/tables/DM_HoatDongTaiChinh.sql) | Mã hoạt động tài chính |
| NamTaiChinh | INT | NOT NULL | | Năm tài chính |
| KinhPhi | DECIMAL(18,2) | | | Kinh phí(VNĐ) |
| NoiDung | TEXT | | | Nội dung hoạt động |

### Indexes

- `IX_HoatDongTaiChinh_MaHoatDong`
- `IX_HoatDongTaiChinh_NamTaiChinh`

---

## VI. [KhoanNopNganSach](../tables/KhoanNopNganSach.sql)

Lưu trữ các khoản nộp ngân sách theo năm tài chính.

### Cấu trúc

| Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|-----|------|-----------|------------|-------|
| **ID** | SERIAL | **PK** | | ID tự tăng |
| MaKhoanNop | VARCHAR(50) | NOT NULL, UNIQUE | | Mã khoản nộp |
| TenKhoanNopNganSach | VARCHAR(500) | NOT NULL | | Tên khoản nộp ngân sách |
| SoTien | DECIMAL(18,2) | NOT NULL | | Số tiền nộp |
| NamTaiChinh | INT | NOT NULL | | Năm tài chính |

### Indexes

- `IX_KhoanNopNganSach_MaKhoanNop`
- `IX_KhoanNopNganSach_NamTaiChinh`

---

## VII. [KhoanTrichLapQuy](../tables/KhoanTrichLapQuy.sql)

Lưu trữ các khoản trích lập quỹ theo năm tài chính.

### Cấu trúc

| Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|-----|------|-----------|------------|-------|
| **ID** | SERIAL | **PK** | | ID tự tăng |
| MaKhoanTrichLap | VARCHAR(50) | NOT NULL, UNIQUE | | Mã khoản trích lập |
| TenKhoanTrichLapQuy | VARCHAR(500) | NOT NULL | | Tên khoản trích lập quỹ |
| NamTaiChinh | INT | NOT NULL | | Năm tài chính |
| SoTien | DECIMAL(18,2) | NOT NULL | | Số tiền |

### Indexes

- `IX_KhoanTrichLapQuy_MaKhoanTrichLap`
- `IX_KhoanTrichLapQuy_NamTaiChinh`
