# Views PostgreSQL - Module Tài chính Tài sản

Tài liệu mô tả các PostgreSQL Views để đọc và hiển thị dữ liệu tài chính và tài sản.

> [!NOTE]
> Tất cả Views đều hiển thị dữ liệu như file import mẫu (excel).

---

## Tổng quan Views

| # | View | Mô tả |
|---|------|-------|
| 1 | [V_TaiSanDonVi](#i-v_taisandonvi) | Tài sản đơn vị |
| 2 | [V_ChiTietTaiSanDonVi](#ii-v_chitiettaisandonvi) | Chi tiết tài sản đơn vị |
| 3 | [V_LoaiThuChi](#iii-v_loaithuchi) | Loại thu chi |
| 4 | [V_ChiTietThuChi](#iv-v_chitietthuchi) | Chi tiết khoản thu chi |
| 5 | [V_HoatDongTaiChinh](#v-v_hoatdongtaichinh) | Hoạt động tài chính |
| 6 | [V_KhoanNopNganSach](#vi-v_khoannopngansach) | Khoản nộp ngân sách |
| 7 | [V_KhoanTrichLapQuy](#vii-v_khoantrichlapquy) | Khoản trích lập quỹ |

---

## I. [V_TaiSanDonVi](../views/V_TaiSanDonVi.sql)

Hiển thị danh sách loại tài sản của đơn vị.

```sql
SELECT * FROM V_TaiSanDonVi;
```

### Các cột

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| ID | INT | ID bản ghi |
| MaLoaiTaiSan | VARCHAR | Mã loại tài sản |
| TenLoaiTaiSan | VARCHAR | Tên loại tài sản |
| MoTa | TEXT | Mô tả loại tài sản |
| NamTaiChinh | VARCHAR | Năm tài chính |

---

## II. [V_ChiTietTaiSanDonVi](../views/V_ChiTietTaiSanDonVi.sql)

Hiển thị chi tiết tài sản của đơn vị.

```sql
SELECT * FROM V_ChiTietTaiSanDonVi;
```

### Các cột

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| ID | INT | ID bản ghi |
| MaLoaiTaiSan | VARCHAR | Mã loại tài sản |
| MaTaiSan | VARCHAR | Mã tài sản |
| TenTaiSan | VARCHAR | Tên tài sản |
| NguyenGia | DECIMAL | Nguyên giá |
| TinhTrang | VARCHAR | Tình trạng thiết bị |
| ChuSoHuu | VARCHAR | Chủ sở hữu |
| TrangThaiSuDung | VARCHAR | Trạng thái sử dụng |

---

## III. [V_LoaiThuChi](../views/V_LoaiThuChi.sql)

Hiển thị danh sách loại thu chi với tên phân loại.

```sql
SELECT * FROM V_LoaiThuChi;
```

### Các cột

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| ID | INT | ID bản ghi |
| MaLoaiThuChi | VARCHAR | Mã loại thu chi |
| PhanLoai | VARCHAR | Phân loại |
| TenLoaiThuChi | VARCHAR | Tên loại thu chi |
| MoTa | TEXT | Mô tả loại thu chi |

---

## IV. [V_ChiTietThuChi](../views/V_ChiTietThuChi.sql)

Hiển thị chi tiết khoản thu chi.

```sql
SELECT * FROM V_ChiTietThuChi;
```

### Các cột

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| ID | INT | ID bản ghi |
| MaLoaiThuChi | VARCHAR | Mã loại thu chi |
| TenKhoanThuChi | VARCHAR | Tên khoản thu chi |
| NamTaiChinh | VARCHAR | Năm tài chính |
| SoTien | DECIMAL | Số tiền |

---

## V. [V_HoatDongTaiChinh](../views/V_HoatDongTaiChinh.sql)

Hiển thị thông tin hoạt động tài chính .

```sql
SELECT * FROM V_HoatDongTaiChinh;
```

### Các cột

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| ID | INT | ID bản ghi |
| MaHoatDongTaiChinh | INT | Mã hoạt động tài chính |
| TenHoatDong | VARCHAR | Tên hoạt động |
| NamTaiChinh | VARCHAR | Năm tài chính |
| KinhPhi | DECIMAL | Kinh phí(VNĐ) |
| NoiDung | TEXT | Nội dung hoạt động tài chính |

---

## VI. [V_KhoanNopNganSach](../views/V_KhoanNopNganSach.sql)

Hiển thị thông tin khoản nộp ngân sách.

```sql
SELECT * FROM V_KhoanNopNganSach;
```

### Các cột

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| ID | INT | ID bản ghi |
| MaKhoanNop | VARCHAR | Mã khoản nộp |
| TenKhoanNopNganSach | VARCHAR | Tên khoản nộp ngân sách |
| SoTien | DECIMAL | Số tiền |
| NamTaiChinh | VARCHAR | Năm tài chính |

---

## VII. [V_KhoanTrichLapQuy](../views/V_KhoanTrichLapQuy.sql)

Hiển thị thông tin khoản trích lập quỹ.

```sql
SELECT * FROM V_KhoanTrichLapQuy;
```

### Các cột

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| ID | INT | ID bản ghi |
| MaKhoanTrichLap | VARCHAR | Mã khoản trích lập |
| TenKhoanTrichLapQuy | VARCHAR | Tên khoản trích lập quỹ |
| NamTaiChinh | VARCHAR | Năm tài chính |
| SoTien | DECIMAL | Số tiền |
