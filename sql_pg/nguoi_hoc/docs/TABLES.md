# Tables PostgreSQL - Module Người học

Tài liệu mô tả chi tiết 11 bảng PostgreSQL trong module Người học.

> [!NOTE]
> Tất cả các bảng đều có khóa chính là `ID` (SERIAL) và các trường audit `CreatedAt`, `UpdatedAt`.

---

## Tổng quan Tables

| # | Bảng | Sheet | Mô tả |
|---|------|-------|-------|
| 1 | [NguoiHoc](#i-nguoihoc) | TT | Thông tin chung học viên |
| 2 | [HocTapSinhVien](#ii-hoctapsinhvien) | HT_SV | Thông tin học tập sinh viên (Đại học) |
| 3 | [HocTapHocVien](#iii-hoctaphocvien) | HT_HV | Thông tin học tập học viên (Cao học) |
| 4 | [HocTapNghienCuuSinh](#iv-hoctapnghiencuusinh) | HT_NCS | Thông tin học tập nghiên cứu sinh (Tiến sĩ) |
| 5 | [GiaoDucTheChat](#v-giaoducthechat) | GDTC | Thông tin người học giáo dục thể chất |
| 6 | [ViPham](#vi-vipham) | VP | Thông tin học vi phạm |
| 7 | [HocBong](#vii-hocbong) | HP | Thông tin học bổng |
| 8 | [ViecLamSauTotNghiep](#viii-vieclamsautotnghiep) | VL | Thông tin việc làm sau tốt nghiệp |
| 9 | [KhenThuong](#ix-khenthuong) | KT | Danh hiệu thi đua, giải thưởng, khen thưởng người học |
| 10 | [KyLuat](#x-kyluat) | KL | Kỷ luật người học |
| 11 | [VayTinDung](#xi-vaytindung) | VTD | Người học vay tín dụng |

---

## I. [NguoiHoc](../tables/NguoiHoc.sql)

Thông tin chung học viên.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | HoVaTen | VARCHAR(200) | NOT NULL | | Họ và tên |
| 3 | NgaySinh | DATE | NOT NULL | | Ngày tháng năm sinh |
| 4 | MaGioiTinh | VARCHAR(2) | NOT NULL | [`DM_GioiTinh(Ma)`](../../danh_muc/tables/DM_GioiTinh.sql) | Mã giới tính |
| 5 | Email | VARCHAR(100) | UNIQUE | | Email |
| 6 | DienThoai | VARCHAR(20) | | | Số điện thoại |
| 7 | SoCCCD | VARCHAR(20) | NOT NULL, UNIQUE | | Số CCCD/Hộ chiếu |
| 8 | SoSoBaoHiem | VARCHAR(50) | | | Số sổ bảo hiểm |
| 9 | MaQuocTich | VARCHAR(10) | NOT NULL | [`DM_QuocTich(Ma)`](../../danh_muc/tables/DM_QuocTich.sql) | Mã quốc tịch |
| 10 | MaDanToc | INT | NOT NULL | [`DM_DanToc(Ma)`](../../danh_muc/tables/DM_DanToc.sql) | Mã dân tộc |
| 11 | MaTonGiao | VARCHAR(2) | | [`DM_TonGiao(Ma)`](../../danh_muc/tables/DM_TonGiao.sql) | Mã tôn giáo |
| 12 | MaLoaiKhuyetTat | VARCHAR(2) | | [`DM_LoaiKhuyetTat(Ma)`](../../danh_muc/tables/DM_LoaiKhuyetTat.sql) | Mã loại khuyết tật |
| 13 | MaTinhThuongTru | INT | | [`DM_TinhThanhPho(ID)`](../../danh_muc/tables/DM_TinhThanhPho.sql) | Mã Tỉnh/thành phố thường trú |
| 14 | MaXaPhuongThuongTru | INT | | [`DM_XaPhuong(ID)`](../../danh_muc/tables/DM_XaPhuong.sql) | Mã Xã/Phường thường trú |
| 15 | NoiSinh | VARCHAR(500) | | | Nơi sinh |
| 16 | QueQuan | VARCHAR(500) | | | Quê quán |
| 17 | NgayVaoDoan | DATE | | | Ngày vào đoàn |
| 18 | NgayVaoDang | DATE | | | Ngày vào đảng |
| 19 | NgayVaoDangChinhThuc | DATE | | | Ngày vào đảng chính thức |

### Indexes

- `IX_NguoiHoc_HoVaTen`
- `IX_NguoiHoc_NgaySinh`
- `IX_NguoiHoc_MaGioiTinh`
- `IX_NguoiHoc_MaDanToc`
- `IX_NguoiHoc_MaTinhThuongTru`

---

## II. [HocTapSinhVien](../tables/HocTapSinhVien.sql)

Thông tin học tập sinh viên (Đại học).

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | NguoiHocID | INT | NOT NULL | [`NguoiHoc(ID)`](../tables/NguoiHoc.sql) | ID người học |
| 3 | MaSinhVien | VARCHAR(50) | UNIQUE | | Mã sinh viên |
| 4 | MaDoiTuongDauVao | INT | NOT NULL | [`DM_DoiTuongDauVao(Ma)`](../../danh_muc/tables/DM_DoiTuongDauVao.sql) | Mã đối tượng đầu vào |
| 5 | SoQDTrungTuyen | VARCHAR(100) | | | Số quyết định trúng tuyển |
| 6 | NgayKyQDTrungTuyen | DATE | | | Ngày ký quyết định trúng tuyển |
| 7 | MaSinhVienNam | VARCHAR(2) | NOT NULL | [`DM_SinhVienNam(Ma)`](../../danh_muc/tables/DM_SinhVienNam.sql) | Sinh viên năm |
| 8 | KetQuaTuyenSinh | VARCHAR(500) | | | Kết quả tuyển sinh |
| 9 | MaCTDT | VARCHAR(50) | NOT NULL | [`ChuongTrinhDaoTao(MaChuongTrinhDaoTao)`](../../chuong_trinh_dao_tao/tables/ChuongTrinhDaoTao.sql) | Mã chương trình đào tạo |
| 10 | MaLoaiHinhDaoTao | INT | NOT NULL | [`DM_LoaiHinhDaoTao(Ma)`](../../danh_muc/tables/DM_LoaiHinhDaoTao.sql) | Mã loại hình đào tạo |
| 11 | DaoTaoTuNam | INT | NOT NULL | | Đào tạo từ năm |
| 12 | DaoTaoDenNam | INT | NOT NULL | | Đào tạo đến năm |
| 13 | Khoa | VARCHAR(200) | | | khoa |
| 14 | LopSinhHoat | VARCHAR(100) | | | Lớp sinh hoạt/Lớp niên chế |
| 15 | BangTNLienThong | INT | DEFAULT 2 | [`DM_LuaChon(Ma)`](../../danh_muc/tables/DM_LuaChon.sql) | Bằng tốt nghiệp liên thông |
| 16 | ONoiTru | INT | DEFAULT 2 | [`DM_LuaChon(Ma)`](../../danh_muc/tables/DM_LuaChon.sql) | Đang ở nội trú |
| 17 | NgayNhapHoc | DATE | NOT NULL | | Ngày nhập học |
| 18 | MaTrangThaiHoc | VARCHAR(2) | NOT NULL | [`DM_TrangThaiHoc(Ma)`](../../danh_muc/tables/DM_TrangThaiHoc.sql) | Mã trạng thái học |
| 19 | NgayChuyenTrangThai | DATE | | | Ngày chuyển trạng thái |
| 20 | SoQDThoiHocBaoLuu | VARCHAR(100) | | | Số quyết định(Thôi học/Buộc thôi học/Bảo lưu...) |
| 21 | ThoiGianTotNghiep | DATE | | | Thời gian tốt nghiệp |
| 22 | MaLoaiTotNghiep | VARCHAR(2) | | [`DM_LoaiTotNghiep(Ma)`](../../danh_muc/tables/DM_LoaiTotNghiep.sql) | Mã loại tốt nghiệp |
| 23 | SoQDTotNghiep | VARCHAR(100) | | | Số quyết định tốt nghiệp |
| 24 | NgayQDCongNhanTN | DATE | | | Ngày QĐ công nhận tốt nghiệp |

### Indexes

- `IX_HocTapSV_NguoiHocID`
- `IX_HocTapSV_MaTrangThaiHoc`
- `IX_HocTapSV_MaCTDT`
- `IX_HocTapSV_MaLoaiHinhDaoTao`
- `IX_HocTapSV_NgayNhapHoc`
- `IX_HocTapSV_DaoTaoTuNam`
- `IX_HocTapSV_MaSinhVien`

---

## III. [HocTapHocVien](../tables/HocTapHocVien.sql)

Thông tin học tập học viên (Cao học).

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | NguoiHocID | INT | NOT NULL | [`NguoiHoc(ID)`](../tables/NguoiHoc.sql) | ID người học |
| 3 | MaHocVien | VARCHAR(50) | UNIQUE | | Mã học viên |
| 4 | MaDoiTuongDauVao | INT | NOT NULL | [`DM_DoiTuongDauVao(Ma)`](../../danh_muc/tables/DM_DoiTuongDauVao.sql) | Mã đối tượng đầu vào |
| 5 | MaSinhVienNam | VARCHAR(2) | NOT NULL | [`DM_SinhVienNam(Ma)`](../../danh_muc/tables/DM_SinhVienNam.sql) | Sinh viên năm |
| 6 | MaCTDT | VARCHAR(50) | NOT NULL | [`ChuongTrinhDaoTao(MaChuongTrinhDaoTao)`](../../chuong_trinh_dao_tao/tables/ChuongTrinhDaoTao.sql) | Mã chương trình đào tạo |
| 7 | MaLoaiHinhDaoTao | INT | NOT NULL | [`DM_LoaiHinhDaoTao(Ma)`](../../danh_muc/tables/DM_LoaiHinhDaoTao.sql) | Mã loại hình đào tạo |
| 8 | DaoTaoTuNam | INT | NOT NULL | | Đào tạo từ năm |
| 9 | DaoTaoDenNam | INT | NOT NULL | | Đào tạo đến năm |
| 10 | NgayNhapHoc | DATE | NOT NULL | | Ngày nhập học |
| 11 | MaTrangThaiHoc | VARCHAR(2) | NOT NULL | [`DM_TrangThaiHoc(Ma)`](../../danh_muc/tables/DM_TrangThaiHoc.sql) | Mã trạng thái học |
| 12 | NgayChuyenTrangThai | DATE | | | Ngày chuyển trạng thái |
| 13 | SoQDThoiHocBaoLuu | VARCHAR(100) | | | Số quyết định(Thôi học/Buộc thôi học/Bảo lưu...) |
| 14 | TenLuanVan | VARCHAR(1000) | | | Tên luận văn/luận án |
| 15 | NgayBaoVeCapTruong | DATE | | | Ngày bảo vệ cấp trường |
| 16 | NgayBaoVeCapCoSo | DATE | | | Ngày bảo vệ cấp cơ sở |
| 17 | QuyChuanNHD | VARCHAR(200) | | | Quy chuẩn người hướng dẫn |
| 18 | CCCDNHDChinh | VARCHAR(20) | | [`CanBo(SoCCCD)`](../../can_bo/tables/CanBo.sql) | CCCD người hướng dẫn chính |
| 19 | CCCDNHDPhu | VARCHAR(20) | | [`CanBo(SoCCCD)`](../../can_bo/tables/CanBo.sql) | CCCD người hướng dẫn phụ |
| 20 | SoQDCongNhan | VARCHAR(100) | | | Số QĐ công nhận |
| 21 | NgayQDCongNhan | DATE | | | Ngày QĐ công nhận |
| 22 | MaLoaiTotNghiep | VARCHAR(2) | | [`DM_LoaiTotNghiep(Ma)`](../../danh_muc/tables/DM_LoaiTotNghiep.sql) | Mã loại tốt nghiệp |
| 23 | SoQDHDBVCapCS | VARCHAR(100) | | | Số QĐ thành lập HĐ bảo vệ cấp cơ sở |
| 24 | NgayQDHDBVCapCS | DATE | | | Ngày QĐ thành lập HĐ bảo vệ cấp cơ sở |
| 25 | SoQDHDBVCapTruong | VARCHAR(100) | | | Số QĐ thành lập HĐ bảo vệ cấp trường |
| 26 | NgayQDHDBVCapTruong | DATE | | | Ngày QĐ thành lập HĐ bảo vệ cấp trường |

### Indexes

- `IX_HocTapHV_NguoiHocID`
- `IX_HocTapHV_MaTrangThaiHoc`
- `IX_HocTapHV_MaCTDT`
- `IX_HocTapHV_NgayNhapHoc`
- `IX_HocTapHV_MaHocVien`

---

## IV. [HocTapNghienCuuSinh](../tables/HocTapNghienCuuSinh.sql)

Thông tin học tập nghiên cứu sinh (Tiến sĩ).

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | NguoiHocID | INT | NOT NULL | [`NguoiHoc(ID)`](../tables/NguoiHoc.sql) | ID người học |
| 3 | MaHocVienNCS | VARCHAR(50) | UNIQUE | | Mã NCS |
| 4 | MaDoiTuongDauVao | INT | NOT NULL | [`DM_DoiTuongDauVao(Ma)`](../../danh_muc/tables/DM_DoiTuongDauVao.sql) | Mã đối tượng đầu vào |
| 5 | MaSinhVienNam | VARCHAR(2) | NOT NULL | [`DM_SinhVienNam(Ma)`](../../danh_muc/tables/DM_SinhVienNam.sql) | Sinh viên năm |
| 6 | MaCTDT | VARCHAR(50) | NOT NULL | [`ChuongTrinhDaoTao(MaChuongTrinhDaoTao)`](../../chuong_trinh_dao_tao/tables/ChuongTrinhDaoTao.sql) | Mã chương trình đào tạo |
| 7 | MaLoaiHinhDaoTao | INT | NOT NULL | [`DM_LoaiHinhDaoTao(Ma)`](../../danh_muc/tables/DM_LoaiHinhDaoTao.sql) | Mã loại hình đào tạo |
| 8 | DaoTaoTuNam | INT | NOT NULL | | Đào tạo từ năm |
| 9 | DaoTaoDenNam | INT | NOT NULL | | Đào tạo đến năm |
| 10 | NgayNhapHoc | DATE | NOT NULL | | Ngày nhập học |
| 11 | MaTrangThaiHoc | VARCHAR(2) | NOT NULL | [`DM_TrangThaiHoc(Ma)`](../../danh_muc/tables/DM_TrangThaiHoc.sql) | Mã trạng thái học |
| 12 | NgayChuyenTrangThai | DATE | | | Ngày chuyển trạng thái |
| 13 | SoQDThoiHocBaoLuu | VARCHAR(100) | | | Số quyết định(Thôi học/Buộc thôi học/Bảo lưu...) |
| 14 | TenLuanVan | VARCHAR(1000) | | | Tên luận văn/luận án |
| 15 | NgayBaoVeCapTruong | DATE | | | Ngày bảo vệ cấp trường |
| 16 | NgayBaoVeCapCoSo | DATE | | | Ngày bảo vệ cấp cơ sở |
| 17 | QuyChuanNHD | VARCHAR(200) | | | Quy chuẩn người hướng dẫn |
| 18 | CCCDNHDChinh | VARCHAR(20) | | [`CanBo(SoCCCD)`](../../can_bo/tables/CanBo.sql) | CCCD người hướng dẫn chính |
| 19 | CCCDNHDPhu | VARCHAR(20) | | [`CanBo(SoCCCD)`](../../can_bo/tables/CanBo.sql) | CCCD người hướng dẫn phụ |
| 20 | SoQDCongNhan | VARCHAR(100) | | | Số QĐ công nhận |
| 21 | NgayQDCongNhan | DATE | | | Ngày QĐ công nhận |
| 22 | MaLoaiTotNghiep | VARCHAR(2) | | [`DM_LoaiTotNghiep(Ma)`](../../danh_muc/tables/DM_LoaiTotNghiep.sql) | Mã loại tốt nghiệp |
| 23 | SoQDHDBVCapCS | VARCHAR(100) | | | Số QĐ thành lập HĐ bảo vệ cấp cơ sở |
| 24 | NgayQDHDBVCapCS | DATE | | | Ngày QĐ thành lập HĐ bảo vệ cấp cơ sở |
| 25 | SoQDHDBVCapTruong | VARCHAR(100) | | | Số QĐ thành lập HĐ bảo vệ cấp trường |
| 26 | NgayQDHDBVCapTruong | DATE | | | Ngày QĐ thành lập HĐ bảo vệ cấp trường |

### Indexes

- `IX_HocTapNCS_NguoiHocID`
- `IX_HocTapNCS_MaTrangThaiHoc`
- `IX_HocTapNCS_MaCTDT`
- `IX_HocTapNCS_NgayNhapHoc`
- `IX_HocTapNCS_MaHocVienNCS`

---

## V. [GiaoDucTheChat](../tables/GiaoDucTheChat.sql)

Thông tin người học giáo dục thể chất.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | NguoiHocID | INT | NOT NULL | [`NguoiHoc(ID)`](../tables/NguoiHoc.sql) | ID người học |
| 3 | KetQuaHocTap | VARCHAR(500) | | | Kết quả học tập |
| 4 | TieuChuanDanhGiaXepLoai | VARCHAR(500) | | | Tiêu chuẩn đánh giá, xếp loại thể lực học sinh, sinh viên |

### Indexes

- `IX_GDTC_NguoiHocID`

---

## VI. [ViPham](../tables/ViPham.sql)

Thông tin học vi phạm.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | NguoiHocID | INT | NOT NULL | [`NguoiHoc(ID)`](../tables/NguoiHoc.sql) | ID người học |
| 3 | ThoiGianViPham | DATE | NOT NULL | | Thời gian vi phạm |
| 4 | NoiDungViPham | VARCHAR(1000) | | | Nội dung vi phạm |
| 5 | HinhThucXuLy | VARCHAR(500) | | | Hình thức xử lý |
| 6 | MaLoaiViPham | VARCHAR(2) | NOT NULL | [`DM_LoaiViPham(Ma)`](../../danh_muc/tables/DM_LoaiViPham.sql) | Mã loại vi phạm |

### Indexes

- `IX_ViPham_NguoiHocID`
- `IX_ViPham_ThoiGianViPham`
- `IX_ViPham_MaLoaiViPham`

---

## VII. [HocBong](../tables/HocBong.sql)

Thông tin học bổng.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | NguoiHocID | INT | NOT NULL | [`NguoiHoc(ID)`](../tables/NguoiHoc.sql) | ID người học |
| 3 | TenHocBong | VARCHAR(500) | | | Tên học bổng |
| 4 | DonViTaiTro | VARCHAR(500) | | | Đơn vị tài trợ |
| 5 | ThoiGianTraoTang | DATE | | | Thời gian trao tặng học bổng |
| 6 | MaLoaiHocBong | INT | | [`DM_LoaiHocBong(Ma)`](../../danh_muc/tables/DM_LoaiHocBong.sql) | Mã loại học bổng |
| 7 | GiaTriHocBong | DECIMAL(18,0) | | | Giá trị học bổng |

### Indexes

- `IX_HocBong_NguoiHocID`
- `IX_HocBong_ThoiGianTraoTang`
- `IX_HocBong_MaLoaiHocBong`

---

## VIII. [ViecLamSauTotNghiep](../tables/ViecLamSauTotNghiep.sql)

Thông tin việc làm sau tốt nghiệp.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | NguoiHocID | INT | NOT NULL | [`NguoiHoc(ID)`](../tables/NguoiHoc.sql) | ID người học |
| 3 | TenDonViCapBang | VARCHAR(500) | | | Tên đơn vị cấp bằng |
| 4 | DonViTuyenDung | VARCHAR(500) | | | Đơn vị tuyển dụng |
| 5 | MaHinhThucTuyenDung | INT | | [`DM_HinhThucTuyenDung(Ma)`](../../danh_muc/tables/DM_HinhThucTuyenDung.sql)| Mã hình thức tuyển dụng |
| 6 | ThoiGianTuyenDung | DATE | NOT NULL | | Thời gian tuyển dụng |
| 7 | MaViTriViecLam | INT | NOT NULL | [`DM_ViTriViecLam(Ma)`](../../danh_muc/tables/DM_ViTriViecLam.sql) | Mã vị trí việc làm |
| 8 | MucLuongKhoiDiem | DECIMAL(18,0) | | | Mức lương khởi điểm |

### Indexes

- `IX_ViecLam_NguoiHocID`
- `IX_ViecLam_ThoiGianTuyenDung`
- `IX_ViecLam_MaViTriViecLam`

---

## IX. [KhenThuong](../tables/KhenThuong.sql)

Danh hiệu thi đua, giải thưởng, khen thưởng người học.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | NguoiHocID | INT | NOT NULL | [`NguoiHoc(ID)`](../tables/NguoiHoc.sql) | ID người học |
| 3 | MaLoaiThiDuaGiaiThuong | INT | NOT NULL | [`DM_LoaiThiDuaGiaiThuong(Ma)`](../../danh_muc/tables/DM_LoaiThiDuaGiaiThuong.sql) | Mã loại danh hiệu thi đua, giải thưởng, khen thưởng |
| 4 | MaThiDuaGiaiThuong | INT | NOT NULL | [`DM_ThiDuaGiaiThuongKhenThuong(ID)`](../../danh_muc/tables/DM_ThiDuaGiaiThuongKhenThuong.sql) | Mã danh hiệu thi đua, giải thưởng, khen thưởng |
| 5 | SoQDKhenThuong | VARCHAR(100) | | | Số quyết định khen thưởng |
| 6 | MaPhuongThucKhenThuong | INT | | [`DM_PhuongThucKhenThuong(Ma)`](../../danh_muc/tables/DM_PhuongThucKhenThuong.sql) | Mã phương thức khen thưởng |
| 7 | NamKhenThuong | INT | NOT NULL | | Năm khen thưởng |
| 8 | MaCapKhenThuong | INT | | [`DM_CapKhenThuong(Ma)`](../../danh_muc/tables/DM_CapKhenThuong.sql) | Mã cấp khen thưởng |

### Indexes

- `IX_KhenThuong_NguoiHocID`
- `IX_KhenThuong_NamKhenThuong`
- `IX_KhenThuong_MaLoaiThiDuaGT`
- `IX_KhenThuong_MaCapKhenThuong`

---

## X. [KyLuat](../tables/KyLuat.sql)

Kỷ luật người học.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | NguoiHocID | INT | NOT NULL | [`NguoiHoc(ID)`](../tables/NguoiHoc.sql) | ID người học |
| 3 | MaLoaiKyLuat | INT | NOT NULL | [`DM_LoaiKyLuat(Ma)`](../../danh_muc/tables/DM_LoaiKyLuat.sql) | Mã loại kỷ luật |
| 4 | LyDo | VARCHAR(1000) | | | Lý do |
| 5 | MaCapQuyetDinh | INT | | [`DM_CapKhenThuong(Ma)`](../../danh_muc/tables/DM_CapKhenThuong.sql) | Mã cấp quyết định |
| 6 | SoQuyetDinh | VARCHAR(100) | | | Số quyết định |
| 7 | NgayQuyetDinh | DATE | | | Ngày tháng năm quyết định |
| 8 | NamBiKyLuat | INT | | | Năm bị kỷ luật |

### Indexes

- `IX_KyLuat_NguoiHocID`
- `IX_KyLuat_MaLoaiKyLuat`
- `IX_KyLuat_NamBiKyLuat`

---

## XI. [VayTinDung](../tables/VayTinDung.sql)

Người học vay tín dụng.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | NguoiHocID | INT | NOT NULL | [`NguoiHoc(ID)`](../tables/NguoiHoc.sql) | ID người học |
| 3 | SoTienDuocVay | DECIMAL(18,0) | NOT NULL | | Số tiền được vay |
| 4 | TenToChucTinDung | VARCHAR(500) | | | Tên tổ chức tín dụng |
| 5 | NgayVay | DATE | NOT NULL | | Ngày vay |
| 6 | DiaChi | VARCHAR(500) | | | Địa chỉ |
| 7 | ThoiHanVay | INT | NOT NULL | | Thời hạn vay (tháng) |
| 8 | MaTinhTrangVay | INT | | [`DM_LuaChon(Ma)`](../../danh_muc/tables/DM_LuaChon.sql) | Tình trạng vay |

### Indexes

- `IX_VayTinDung_NguoiHocID`
- `IX_VayTinDung_NgayVay`
- `IX_VayTinDung_MaTinhTrangVay`

---
*Cập nhật lần cuối: 17/01/2026*
