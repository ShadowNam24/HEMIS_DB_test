# Views PostgreSQL - Module Người học

Tài liệu mô tả các PostgreSQL Views để đọc và hiển thị dữ liệu người học.

> [!NOTE]
> Tất cả Views đều hiển thị dữ liệu như file import mẫu (excel).

---

## Tổng quan Views

| # | View | Sheet | Mô tả |
|---|------|--------|-------|
| 1 | [V_ThongTinChung](#i-v_thongtinchung) | TT | Thông tin chung học viên |
| 2 | [V_HocTapSinhVien](#ii-v_hoctapsinhvien) | HT_SV | Thông tin học tập sinh viên (Đại học) |
| 3 | [V_HocTapHocVien](#iii-v_hoctaphocvien) | HT_HV | Thông tin học tập học viên (Cao học) |
| 4 | [V_HocTapNghienCuuSinh](#iv-v_hoctapnghiencuusinh) | HT_NCS | Thông tin học tập nghiên cứu sinh (Tiến sĩ) |
| 5 | [V_GiaoDucTheChat](#v-v_giaoducthechat) | GDTC | Thông tin người học giáo dục thể chất |
| 6 | [V_ViPham](#vi-v_vipham) | VP | Thông tin học vi phạm |
| 7 | [V_HocBong](#vii-v_hocbong) | HP | Thông tin học bổng |
| 8 | [V_ViecLamSauTotNghiep](#viii-v_vieclamsautotnghiep) | VL | Thông tin việc làm sau tốt nghiệp |
| 9 | [V_KhenThuong](#ix-v_khenthuong) | KT | Danh hiệu thi đua, giải thưởng, khen thưởng người học  |
| 10 | [V_KyLuat](#x-v_kyluat) | KL | Kỷ luật người học |
| 11 | [V_VayTinDung](#xi-v_vaytindung) | VTD | Người học vay tín dụng |

---

## I. [V_ThongTinChung](../views/V_ThongTinChung.sql)

Hiển thị thông tin chung học viên.

```sql
SELECT * FROM V_ThongTinChung;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | HoVaTen | VARCHAR | Họ và tên |
| 3 | NgaySinh | VARCHAR | Ngày tháng năm sinh |
| 4 | GioiTinh | VARCHAR | Giới tính |
| 5 | Email | VARCHAR | Email |
| 6 | DienThoai | VARCHAR | Điện thoại |
| 7 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 8 | SoSoBaoHiem | VARCHAR | Số sổ bảo hiểm |
| 9 | QuocTich | VARCHAR | Quốc tịch |
| 10 | DanToc | VARCHAR | Dân tộc |
| 11 | TonGiao | VARCHAR | Tôn giáo |
| 12 | LoaiKhuyetTat | VARCHAR | Loại khuyết tật |
| 13 | TinhThuongTru | VARCHAR | Tỉnh/thành phố thường trú |
| 14 | XaPhuongThuongTru | VARCHAR | Xã/Phường thường trú |
| 15 | NoiSinh | VARCHAR | Nơi sinh |
| 16 | QueQuan | VARCHAR | Quê quán |
| 17 | NgayVaoDoan | VARCHAR | Ngày vào đoàn |
| 18 | NgayVaoDang | VARCHAR | Ngày vào đảng |
| 19 | NgayVaoDangChinhThuc | VARCHAR | Ngày vào đảng chính thức |

---

## II. [V_HocTapSinhVien](../views/V_HocTapSinhVien.sql)

Hiển thị thông tin học tập sinh viên (Đại học).

```sql
SELECT * FROM V_HocTapSinhVien;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | HoVaTen | VARCHAR | Họ và tên |
| 3 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 4 | MaSinhVien | VARCHAR | Mã sinh viên |
| 5 | DoiTuongDauVao | VARCHAR | Đối tượng đầu vào |
| 6 | SoQDTrungTuyen | VARCHAR | Số quyết định trúng tuyển |
| 7 | NgayKyQDTrungTuyen | VARCHAR | Ngày ký quyết định trúng tuyển |
| 8 | SinhVienNam | VARCHAR | Sinh viên năm |
| 9 | KetQuaTuyenSinh | VARCHAR | Kết quả tuyển sinh |
| 10 | MaCTDT | VARCHAR | Mã chương trình đào tạo |
| 11 | LoaiHinhDaoTao | VARCHAR | Loại hình đào tạo |
| 12 | DaoTaoTuNam | INT | Đào tạo từ năm |
| 13 | DaoTaoDenNam | INT | Đào tạo đến năm |
| 14 | Khoa | VARCHAR | Tên khoa |
| 15 | LopSinhHoat | VARCHAR | Lớp sinh hoạt/Lớp niên chế |
| 16 | BangTNLienThong | VARCHAR | Bằng tốt nghiệp liên thông |
| 17 | ONoiTru | VARCHAR | Đang ở nội trú |
| 18 | NgayNhapHoc | VARCHAR | Ngày nhập học |
| 19 | TrangThaiHoc | VARCHAR | Trạng thái học |
| 20 | NgayChuyenTrangThai | VARCHAR | Ngày chuyển trạng thái |
| 21 | SoQDThoiHocBaoLuu | VARCHAR | Số quyết định(Thôi học/Buộc thôi học/Bảo lưu...) |
| 22 | ThoiGianTotNghiep | VARCHAR | Thời gian tốt nghiệp |
| 23 | LoaiTotNghiep | VARCHAR | Loại tốt nghiệp |
| 24 | SoQDTotNghiep | VARCHAR | Số quyết định tốt nghiệp |
| 25 | NgayQDCongNhanTN | VARCHAR | Ngày QĐ công nhận tốt nghiệp |

---

## III. [V_HocTapHocVien](../views/V_HocTapHocVien.sql)

Hiển thị thông tin học tập học viên (Cao học).

```sql
SELECT * FROM V_HocTapHocVien;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | HoVaTen | VARCHAR | Họ và tên |
| 3 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 4 | MaHocVien | VARCHAR | Mã học viên |
| 5 | DoiTuongDauVao | VARCHAR | Đối tượng đầu vào |
| 6 | SinhVienNam | VARCHAR | Sinh viên năm |
| 7 | MaCTDT | VARCHAR | Mã chương trình đào tạo |
| 8 | LoaiHinhDaoTao | VARCHAR | Loại hình đào tạo |
| 9 | DaoTaoTuNam | INT | Đào tạo từ năm |
| 10 | DaoTaoDenNam | INT | Đào tạo đến năm |
| 11 | NgayNhapHoc | VARCHAR | Ngày nhập học |
| 12 | TrangThaiHoc | VARCHAR | Trạng thái học |
| 13 | NgayChuyenTrangThai | VARCHAR | Ngày chuyển trạng thái |
| 14 | SoQDThoiHocBaoLuu | VARCHAR | Số quyết định(Thôi học/Buộc thôi học/Bảo lưu...) |
| 15 | TenLuanVan | VARCHAR | Tên luận văn/luận án |
| 16 | NgayBaoVeCapTruong | VARCHAR | Ngày bảo vệ cấp trường |
| 17 | NgayBaoVeCapCoSo | VARCHAR | Ngày bảo vệ cấp cơ sở |
| 18 | QuyChuanNHD | VARCHAR | Quy chuẩn người hướng dẫn |
| 19 | CCCDNHDChinh | VARCHAR | CCCD người hướng dẫn chính |
| 20 | CCCDNHDPhu | VARCHAR | CCCD người hướng dẫn phụ |
| 21 | SoQDCongNhan | VARCHAR | Số QĐ công nhận |
| 22 | NgayQDCongNhan | VARCHAR | Ngày QĐ công nhận |
| 23 | LoaiTotNghiep | VARCHAR | Loại tốt nghiệp |
| 24 | SoQDHDBVCapCS | VARCHAR | Số QĐ thành lập HĐ bảo vệ cấp cơ sở |
| 25 | NgayQDHDBVCapCS | VARCHAR | Ngày QĐ thành lập HĐ bảo vệ cấp cơ sở |
| 26 | SoQDHDBVCapTruong | VARCHAR | Số QĐ thành lập HĐ bảo vệ cấp trường |
| 27 | NgayQDHDBVCapTruong | VARCHAR | Ngày QĐ thành lập HĐ bảo vệ cấp trường |

---

## IV. [V_HocTapNghienCuuSinh](../views/V_HocTapNghienCuuSinh.sql)

Hiển thị thông tin học tập nghiên cứu sinh (Tiến sĩ).

```sql
SELECT * FROM V_HocTapNghienCuuSinh;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | HoVaTen | VARCHAR | Họ và tên |
| 3 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 4 | MaHocVienNCS | VARCHAR | Mã NCS |
| 5 | DoiTuongDauVao | VARCHAR | Đối tượng đầu vào |
| 6 | SinhVienNam | VARCHAR | Sinh viên năm |
| 7 | MaCTDT | VARCHAR | Mã chương trình đào tạo |
| 8 | LoaiHinhDaoTao | VARCHAR | Loại hình đào tạo |
| 9 | DaoTaoTuNam | INT | Đào tạo từ năm |
| 10 | DaoTaoDenNam | INT | Đào tạo đến năm |
| 11 | NgayNhapHoc | VARCHAR | Ngày nhập học |
| 12 | TrangThaiHoc | VARCHAR | Trạng thái học |
| 13 | NgayChuyenTrangThai | VARCHAR | Ngày chuyển trạng thái |
| 14 | SoQDThoiHocBaoLuu | VARCHAR | Số quyết định(Thôi học/Buộc thôi học/Bảo lưu...) |
| 15 | TenLuanVan | VARCHAR | Tên luận văn/luận án |
| 16 | NgayBaoVeCapTruong | VARCHAR | Ngày bảo vệ cấp trường |
| 17 | NgayBaoVeCapCoSo | VARCHAR | Ngày bảo vệ cấp cơ sở |
| 18 | QuyChuanNHD | VARCHAR | Quy chuẩn người hướng dẫn |
| 19 | CCCDNHDChinh | VARCHAR | CCCD người hướng dẫn chính |
| 20 | CCCDNHDPhu | VARCHAR | CCCD người hướng dẫn phụ |
| 21 | SoQDCongNhan | VARCHAR | Số QĐ công nhận |
| 22 | NgayQDCongNhan | VARCHAR | Ngày QĐ công nhận |
| 23 | LoaiTotNghiep | VARCHAR | Loại tốt nghiệp |
| 24 | SoQDHDBVCapCS | VARCHAR | Số QĐ thành lập HĐ bảo vệ cấp cơ sở |
| 25 | NgayQDHDBVCapCS | VARCHAR | Ngày QĐ thành lập HĐ bảo vệ cấp cơ sở |
| 26 | SoQDHDBVCapTruong | VARCHAR | Số QĐ thành lập HĐ bảo vệ cấp trường |
| 27 | NgayQDHDBVCapTruong | VARCHAR | Ngày QĐ thành lập HĐ bảo vệ cấp trường |

---

## V. [V_GiaoDucTheChat](../views/V_GiaoDucTheChat.sql)

Hiển thị thông tin người học giáo dục thể chất.

```sql
SELECT * FROM V_GiaoDucTheChat;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | HoVaTen | VARCHAR | Họ và tên |
| 3 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 4 | KetQuaHocTap | VARCHAR | Kết quả học tập |
| 5 | TieuChuanDanhGiaXepLoai | VARCHAR | Tiêu chuẩn đánh giá, xếp loại thể lực học sinh, sinh viên |

---

## VI. [V_ViPham](../views/V_ViPham.sql)

Hiển thị thông tin học vi phạm.

```sql
SELECT * FROM V_ViPham;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 3 | ThoiGianViPham | VARCHAR | Thời gian vi phạm |
| 4 | NoiDungViPham | VARCHAR | Nội dung vi phạm |
| 5 | HinhThucXuLy | VARCHAR | Hình thức xử lý |
| 6 | LoaiViPham | VARCHAR | Loại vi phạm |

---

## VII. [V_HocBong](../views/V_HocBong.sql)

Hiển thị thông tin học bổng.

```sql
SELECT * FROM V_HocBong;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 3 | TenHocBong | VARCHAR | Tên học bổng |
| 4 | DonViTaiTro | VARCHAR | Đơn vị tài trợ |
| 5 | ThoiGianTraoTang | VARCHAR | Thời gian trao tặng học bổng |
| 6 | LoaiHocBong | VARCHAR | Loại học bổng |
| 7 | GiaTriHocBong | DECIMAL | Giá trị học bổng |

---

## VIII. [V_ViecLamSauTotNghiep](../views/V_ViecLamSauTotNghiep.sql)

Hiển thị thông tin việc làm sau tốt nghiệp.

```sql
SELECT * FROM V_ViecLamSauTotNghiep;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 3 | TenDonViCapBang | VARCHAR | Tên đơn vị cấp bằng |
| 4 | DonViTuyenDung | VARCHAR | Đơn vị tuyển dụng |
| 5 | HinhThucTuyenDung | VARCHAR | Hình thức tuyển dụng |
| 6 | ThoiGianTuyenDung | VARCHAR | Thời gian tuyển dụng |
| 7 | ViTriViecLam | VARCHAR | Vị trí việc làm |
| 8 | MucLuongKhoiDiem | DECIMAL | Mức lương khởi điểm |

---

## IX. [V_KhenThuong](../views/V_KhenThuong.sql)

Hiển thị danh hiệu thi đua, giải thưởng, khen thưởng người học.

```sql
SELECT * FROM V_KhenThuong;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 3 | LoaiThiDuaGiaiThuong | VARCHAR | Loại danh hiệu thi đua, giải thưởng, khen thưởng |
| 4 | ThiDuaGiaiThuongKhenThuong | VARCHAR | Danh hiệu thi đua, giải thưởng, khen thưởng |
| 5 | SoQDKhenThuong | VARCHAR | Số quyết định khen thưởng |
| 6 | PhuongThucKhenThuong | VARCHAR | Phương thức khen thưởng |
| 7 | NamKhenThuong | INT | Năm khen thưởng |
| 8 | CapKhenThuong | VARCHAR | Cấp khen thưởng |

---

## X. [V_KyLuat](../views/V_KyLuat.sql)

Hiển thị kỷ luật người học.

```sql
SELECT * FROM V_KyLuat;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 3 | LoaiKyLuat | VARCHAR | Loại kỷ luật |
| 4 | LyDo | VARCHAR | Lý do |
| 5 | CapQuyetDinh | VARCHAR | Cấp quyết định |
| 6 | SoQuyetDinh | VARCHAR | Số quyết định |
| 7 | NgayQuyetDinh | VARCHAR | Ngày tháng năm quyết định |
| 8 | NamBiKyLuat | INT | Năm bị kỷ luật |

---

## XI. [V_VayTinDung](../views/V_VayTinDung.sql)

Hiển thị người học vay tín dụng.

```sql
SELECT * FROM V_VayTinDung;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 3 | SoTienDuocVay | DECIMAL | Số tiền được vay |
| 4 | TenToChucTinDung | VARCHAR | Tên tổ chức tín dụng |
| 5 | NgayVay | VARCHAR | Ngày vay |
| 6 | DiaChi | VARCHAR | Địa chỉ |
| 7 | ThoiHanVay | INT | Thời hạn vay (tháng) |
| 8 | TinhTrangVay | VARCHAR | Tình trạng vay |

---
*Cập nhật lần cuối: 17/01/2026*
