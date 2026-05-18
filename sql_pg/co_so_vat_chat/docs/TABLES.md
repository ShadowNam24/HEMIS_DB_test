# Tables PostgreSQL - Module Cơ sở vật chất

Tài liệu mô tả chi tiết 9 bảng PostgreSQL trong module Cơ sở vật chất.

> [!NOTE]
> Tất cả các bảng đều có khóa chính là `ID` (SERIAL) và các trường audit `CreatedAt`, `UpdatedAt`.

---

## Tổng quan Tables

| # | Bảng | Sheet | Mô tả |
|---|------|-------|-------|
| 1 | [DatDai](#i-datdai) | DATDAI | Cơ sở vật chất và trang thiết bị đất đai |
| 2 | [ToaNha](#ii-toanha) | TOANHA | Danh sách tòa nhà |
| 3 | [PhongHocGiangDuongHoiTruong](#iii-phonghocgiangduonghoitruong) | PHGDHT | Phòng học, giảng đường, hội trường |
| 4 | [KyTucXa](#iv-kytucxa) | KTX | Kí túc xá |
| 5 | [CongTrinhCoSoVatChat](#v-congtrinhcosovatchat) | CTK | Công trình cơ sở vật chất |
| 6 | [PhongThiNghiem](#vi-phongthinghiem) | PTN | Phòng thí nghiệm |
| 7 | [PhongXuongThucHanh](#vii-phongxuongthuchanh) | XTH | Phòng/Xưởng thực hành |
| 8 | [ThietBiPhongThiNghiemThucHanh](#viii-thietbiphongthinghiemthuchanh) | TBIPTN | Thiết bị phòng thí nghiệm/thực hành trên 500 triệu đồng |
| 9 | [ThuVienTrungTamHocLieu](#ix-thuvientrungtamhoclieu) | THUVIEN | Thư viện trung tâm học liệu |

---

## I. [DatDai](../tables/DatDai.sql)

Cơ sở vật chất và trang thiết bị đất đai.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | MaGiayChungNhanQuyenSoHuu | VARCHAR(50) | NOT NULL, UNIQUE | | Mã giấy chứng nhận quyền sở hữu |
| 3 | DienTichDat | DECIMAL(18,2) | NOT NULL | | Diện tích đất (m2) |
| 4 | MaHinhThucSuDung | INT | NOT NULL | [`DM_HinhThucSuDung(Ma)`](../../danh_muc/tables/DM_HinhThucSuDung.sql) | Mã hình thức sử dụng |
| 5 | TenNguoiSoHuu | VARCHAR(255) | | | Tên người/đơn vị/cơ quan sở hữu |
| 6 | MinhChungQuyenSoHuu | VARCHAR(255) | | | Minh chứng quyền sở hữu đất đai |
| 7 | MaMucDichSuDungDat | INT | | [`DM_MucDichSuDungDat(Ma)`](../../danh_muc/tables/DM_MucDichSuDungDat.sql) | Mã mục đích sử dụng đất |
| 8 | NamBatDauSuDung | INT | | | Năm bắt đầu sử dụng của khu đất |
| 9 | ThoiGianSuDung | INT | | | Thời gian sử dụng của khu đất |
| 10 | DienTichDatDaSuDung | DECIMAL(18,2) | NOT NULL | | Diện tích đất đã sử dụng (m2) |
| 11 | MaTinhTrangSuDung | INT | NOT NULL | [`DM_TrangThaiSuDungCSVC(Ma)`](../../danh_muc/tables/DM_TrangThaiSuDungCSVC.sql) | Mã tình trạng sử dụng |
| 12 | NgayChuyenTrangThai | VARCHAR(10) | | | Ngày chuyển trạng thái |
| 13 | MaTinhThanhPho | INT | NOT NULL | [`DM_TinhThanhPho(ID)`](../../danh_muc/tables/DM_TinhThanhPho.sql) | Mã Tỉnh/Thành phố |
| 14 | MaXaPhuong | INT | NOT NULL | [`DM_XaPhuong(ID)`](../../danh_muc/tables/DM_XaPhuong.sql) | Mã Xã/Phường |
| 15 | DiaChi | VARCHAR(255) | | | Địa chỉ |

### Indexes

- `IX_DatDai_MaGiayChungNhanQuyenSoHuu`
- `IX_DatDai_MaTinhTrangSuDung`

---

## II. [ToaNha](../tables/ToaNha.sql)

Danh sách tòa nhà.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | MaToaNha | VARCHAR(50) | NOT NULL, UNIQUE | | Mã tòa nhà |
| 3 | TenToaNha | VARCHAR(255) | NOT NULL | | Tên tòa nhà |
| 4 | DienTichXayDung | DECIMAL(18,2) | NOT NULL | | Diện tích xây dựng |
| 5 | TongDienTichSanXayDung | DECIMAL(18,2) | NOT NULL | | Tổng diện tích sàn xây dựng |
| 6 | SoTang | INT | NOT NULL | | Số tầng |
| 7 | NamDuaVaoSuDung | INT | NOT NULL | | Năm đưa vào sử dụng |
| 8 | MaHinhThucSoHuu | INT | NOT NULL | [`DM_HinhThucSoHuu(Ma)`](../../danh_muc/tables/DM_HinhThucSoHuu.sql) | Mã hình thức sở hữu |
| 9 | DiaChi | VARCHAR(255) | NOT NULL | | Địa chỉ |
| 10 | MaTinhTrangSuDung | INT | NOT NULL | [`DM_TrangThaiSuDungCSVC(Ma)`](../../danh_muc/tables/DM_TrangThaiSuDungCSVC.sql) | Mã tình trạng sử dụng |
| 11 | NgayChuyenTrangThai | VARCHAR(10) | | | Ngày chuyển trạng thái |

### Indexes

- `IX_ToaNha_MaToaNha`
- `IX_ToaNha_MaTinhTrangSuDung`

---

## III. [PhongHocGiangDuongHoiTruong](../tables/PhongHocGiangDuongHoiTruong.sql)

Phòng học, giảng đường, hội trường.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | MaPhongHocGiangDuongHoiTruong | VARCHAR(50) | NOT NULL, UNIQUE | | Mã phòng học, giảng đường, hội trường |
| 3 | TenPhongHocGiangDuongHoiTruong | VARCHAR(255) | NOT NULL | | Tên phòng, giảng đường, hội trường |
| 4 | DienTich | DECIMAL(18,2) | NOT NULL | | Diện tích |
| 5 | MaHinhThucSoHuu | INT | NOT NULL | [`DM_HinhThucSoHuu(Ma)`](../../danh_muc/tables/DM_HinhThucSoHuu.sql) | Mã hình thức sở hữu |
| 6 | NamDuaVaoSuDung | INT | | | Năm đưa vào sử dụng |
| 7 | DiaChi | VARCHAR(255) | | | Địa chỉ |
| 8 | MaTinhTrangSuDung | INT | NOT NULL | [`DM_TrangThaiSuDungCSVC(Ma)`](../../danh_muc/tables/DM_TrangThaiSuDungCSVC.sql) | Mã tình trạng sử dụng |
| 9 | NgayChuyenTrangThai | VARCHAR(10) | | | Ngày chuyển trạng thái |
| 10 | QuyMoChoNgoi | INT | NOT NULL | | Quy mô chỗ ngồi |
| 11 | MaTinhTrangCSVC | INT | NOT NULL | [`DM_TinhTrangCSVC(Ma)`](../../danh_muc/tables/DM_TinhTrangCSVC.sql) | Mã tình trạng CSVC |
| 12 | MaPhanLoaiCSVC | INT | NOT NULL | [`DM_PhanLoaiCSVC(Ma)`](../../danh_muc/tables/DM_PhanLoaiCSVC.sql) | Mã phân loại |
| 13 | MaLoaiPhongHoc | INT | | [`DM_LoaiPhongHoc(Ma)`](../../danh_muc/tables/DM_LoaiPhongHoc.sql) | Mã loại phòng học |
| 14 | MaLoaiDeAnChuongTrinh | INT | NOT NULL | [`DM_LoaiDeAnChuongTrinh(Ma)`](../../danh_muc/tables/DM_LoaiDeAnChuongTrinh.sql) | Mã loại đề án |

### Indexes

- `IX_PHGDHT_MaPhong`
- `IX_PHGDHT_MaTinhTrangCSVC`
- `IX_PHGDHT_MaPhanLoaiCSVC`

---

## IV. [KyTucXa](../tables/KyTucXa.sql)

Kí túc xá.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | MaKyTucXa | VARCHAR(50) | NOT NULL, UNIQUE | | Mã ký túc xá |
| 3 | MaHinhThucSoHuu | INT | NOT NULL | [`DM_HinhThucSoHuu(Ma)`](../../danh_muc/tables/DM_HinhThucSoHuu.sql) | Mã hình thức sở hữu |
| 4 | NamDuaVaoSuDung | INT | | | Năm đưa vào sử dụng |
| 5 | DiaChi | VARCHAR(255) | | | Địa chỉ |
| 6 | MaTinhTrangSuDung | INT | NOT NULL | [`DM_TrangThaiSuDungCSVC(Ma)`](../../danh_muc/tables/DM_TrangThaiSuDungCSVC.sql) | Mã tình trạng sử dụng |
| 7 | NgayChuyenTrangThai | VARCHAR(10) | | | Ngày chuyển trạng thái |
| 8 | TongSoChoO | INT | NOT NULL | | Tổng số chỗ ở KTX |
| 9 | TongDienTich | DECIMAL(18,2) | NOT NULL | | Tổng diện tích |
| 10 | MaTinhTrangCSVC | INT | NOT NULL | [`DM_TinhTrangCSVC(Ma)`](../../danh_muc/tables/DM_TinhTrangCSVC.sql) | Mã tình trạng CSVC |
| 11 | SoPhongO | INT | NOT NULL | | Số phòng ở cho sinh viên |

### Indexes

- `IX_KyTucXa_MaKyTucXa`
- `IX_KyTucXa_MaTinhTrangCSVC`

---

## V. [CongTrinhCoSoVatChat](../tables/CongTrinhCoSoVatChat.sql)

Công trình cơ sở vật chất.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | MaCongTrinh | VARCHAR(50) | NOT NULL, UNIQUE | | Mã công trình |
| 3 | TenCongTrinh | VARCHAR(255) | NOT NULL | | Tên công trình |
| 4 | MaLoaiCongTrinhCSVC | INT | NOT NULL | [`DM_LoaiCongTrinhCSVC(Ma)`](../../danh_muc/tables/DM_LoaiCongTrinhCSVC.sql) | Mã loại công trình |
| 5 | MaMucDichSuDungCSVC | INT | NOT NULL | [`DM_MucDichSuDungCSVC(Ma)`](../../danh_muc/tables/DM_MucDichSuDungCSVC.sql) | Mã mục đích sử dụng |
| 6 | DoiTuongSuDung | VARCHAR(255) | | | Đối tượng sử dụng |
| 7 | DienTichSanXayDung | DECIMAL(18,2) | NOT NULL | | Diện tích sàn xây dựng |
| 8 | NamDuaVaoSuDung | INT | | | Năm đưa vào sử dụng |
| 9 | DiaChi | VARCHAR(255) | | | Địa chỉ |
| 10 | MaTinhTrangSuDung | INT | NOT NULL | [`DM_TrangThaiSuDungCSVC(Ma)`](../../danh_muc/tables/DM_TrangThaiSuDungCSVC.sql) | Mã tình trạng sử dụng |
| 11 | NgayChuyenTrangThai | VARCHAR(10) | | | Ngày chuyển trạng thái |
| 12 | VonBanDau | DECIMAL(18,2) | | | Vốn ban đầu |
| 13 | VonDauTu | DECIMAL(18,2) | | | Vốn đầu tư |
| 14 | MaTinhTrangCSVC | INT | NOT NULL | [`DM_TinhTrangCSVC(Ma)`](../../danh_muc/tables/DM_TinhTrangCSVC.sql) | Mã tình trạng CSVC |
| 15 | MaHinhThucSoHuu | INT | NOT NULL | [`DM_HinhThucSoHuu(Ma)`](../../danh_muc/tables/DM_HinhThucSoHuu.sql) | Mã hình thức sở hữu |
| 16 | MaLuaChon_CongTrinhTrongNha | INT | | [`DM_LuaChon(Ma)`](../../danh_muc/tables/DM_LuaChon.sql) | Mã công trình CSVC trong nhà |
| 17 | SoPhongOCongVuChoCBGD | INT | | | Số phòng ở công vụ cho cán bộ giảng dạy |
| 18 | SoChoOChoCBGD | INT | | | Số chỗ ở cho cán bộ giảng dạy |

### Indexes

- `IX_CTCSVC_MaCongTrinh`
- `IX_CTCSVC_MaLoaiCongTrinhCSVC`
- `IX_CTCSVC_MaTinhTrangCSVC`

---

## VI. [PhongThiNghiem](../tables/PhongThiNghiem.sql)

Phòng thí nghiệm.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | MaCongTrinhCSVC | VARCHAR(50) | NOT NULL, UNIQUE | [`CongTrinhCoSoVatChat(MaCongTrinh)`](../tables/CongTrinhCoSoVatChat.sql) | Mã công trình CSVC |
| 3 | MaLoaiPhongThiNghiem | INT | NOT NULL | [`DM_LoaiPhongThiNghiem(Ma)`](../../danh_muc/tables/DM_LoaiPhongThiNghiem.sql) | Mã loại phòng thí nghiệm |
| 4 | MaLinhVucDaoTao | INT | | [`DM_LinhVucDaoTao(Ma)`](../../danh_muc/tables/DM_LinhVucDaoTao.sql) | Mã phục vụ ngành |
| 5 | MucDoDapUngNhuCauNCKH | VARCHAR(255) | | | Mức độ đáp ứng nhu cầu NCKH |
| 6 | NamDuaVaoSuDung | INT | | | Năm đưa vào sử dụng |

### Indexes

- `IX_PTN_MaCongTrinhCSVC`
- `IX_PTN_MaLoaiPhongThiNghiem`

---

## VII. [PhongXuongThucHanh](../tables/PhongXuongThucHanh.sql)

Phòng/Xưởng thực hành.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | MaCongTrinhCSVC | VARCHAR(50) | NOT NULL, UNIQUE | [`CongTrinhCoSoVatChat(MaCongTrinh)`](../tables/CongTrinhCoSoVatChat.sql) | Mã công trình CSVC |
| 3 | MaLinhVucDaoTao | INT | NOT NULL | [`DM_LinhVucDaoTao(Ma)`](../../danh_muc/tables/DM_LinhVucDaoTao.sql) | Mã phục vụ ngành |
| 4 | MucDoDapUngNhuCauNCKH | VARCHAR(255) | | | Mức độ đáp ứng nhu cầu NCKH |
| 5 | NamDuaVaoSuDung | INT | | | Năm đưa vào sử dụng |

### Indexes

- `IX_PXTH_MaCongTrinhCSVC`
- `IX_PXTH_MaLinhVucDaoTao`

---

## VIII. [ThietBiPhongThiNghiemThucHanh](../tables/ThietBiPhongThiNghiemThucHanh.sql)

Thiết bị phòng thí nghiệm/thực hành trên 500 triệu đồng.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | MaThietBi | VARCHAR(50) | NOT NULL, UNIQUE | | Mã thiết bị |
| 3 | MaCongTrinhCSVC | VARCHAR(50) | NOT NULL | [`CongTrinhCoSoVatChat(MaCongTrinh)`](../tables/CongTrinhCoSoVatChat.sql) | Mã công trình CSVC |
| 4 | TenThietBi | VARCHAR(255) | NOT NULL | | Tên thiết bị |
| 5 | SoLuongThietBiCungLoai | INT | | | Số lượng thiết bị cùng loại |
| 6 | NamDuaVaoSuDung | INT | | | Năm đưa vào sử dụng |
| 7 | MaTinhTrangSuDung | INT | NOT NULL | [`DM_TrangThaiSuDungCSVC(Ma)`](../../danh_muc/tables/DM_TrangThaiSuDungCSVC.sql) | Mã tình trạng sử dụng |
| 8 | NgayChuyenTrangThai | VARCHAR(10) | | | Ngày chuyển trạng thái |
| 9 | NamSanXuat | INT | | | Năm sản xuất |
| 10 | MaQuocTich | VARCHAR(10) | | [`DM_QuocTich(Ma)`](../../danh_muc/tables/DM_QuocTich.sql) | Mã xuất xứ |
| 11 | HangSanXuat | VARCHAR(255) | | | Hãng sản xuất |

### Indexes

- `IX_TBPTNTH_MaThietBi`
- `IX_TBPTNTH_MaCongTrinhCSVC`

---

## IX. [ThuVienTrungTamHocLieu](../tables/ThuVienTrungTamHocLieu.sql)

Thư viện trung tâm học liệu.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | MaThuvienVaTrungTamHocLieu | VARCHAR(50) | NOT NULL, UNIQUE | | Mã thư viện và trung tâm học liệu |
| 3 | TenThuvienVaTrungTamHocLieu | VARCHAR(255) | NOT NULL | | Tên thư viện và trung tâm học liệu |
| 4 | NamDuaVaoSuDung | INT | | | Năm đưa vào sử dụng |
| 5 | DiaChi | VARCHAR(255) | | | Địa chỉ |
| 6 | MaTinhTrangSuDung | INT | NOT NULL | [`DM_TrangThaiSuDungCSVC(Ma)`](../../danh_muc/tables/DM_TrangThaiSuDungCSVC.sql) | Mã tình trạng sử dụng |
| 7 | NgayChuyenTrangThai | VARCHAR(10) | | | Ngày chuyển trạng thái |
| 8 | DienTich | DECIMAL(18,2) | | | Diện tích |
| 9 | DienTichPhongDoc | DECIMAL(18,2) | | | Diện tích phòng đọc |
| 10 | SoPhongDoc | INT | | | Số phòng đọc |
| 11 | SoLuongMayTinh | INT | | | Số lượng máy tính |
| 12 | SoLuongChoNgoiDocSach | INT | | | Số lượng chỗ ngồi đọc sách |
| 13 | MaTinhTrangCSVC | INT | NOT NULL | [`DM_TinhTrangCSVC(Ma)`](../../danh_muc/tables/DM_TinhTrangCSVC.sql) | Mã tình trạng CSVC |
| 14 | MaHinhThucSoHuu | INT | NOT NULL | [`DM_HinhThucSoHuu(Ma)`](../../danh_muc/tables/DM_HinhThucSoHuu.sql) | Mã hình thức sở hữu |
| 15 | SoLuongSach | INT | | | Số lượng sách |
| 16 | SoLuongTapChi | INT | | | Số lượng tạp chí |
| 17 | SoLuongSachDienTu | INT | | | Số lượng sách điện tử |
| 18 | SoLuongTapChiDienTu | INT | | | Số lượng tạp chí điện tử |
| 19 | SoLuongThuVienLienKetTrongNuoc | INT | | | Số lượng thư viện liên kết trong nước |
| 20 | SoLuongThuVienDienTuLienKetNuocNgoai | INT | | | Số lượng thư viện điện tử liên kết nước ngoài |
| 21 | SoLuongDauSach | INT | | | Số lượng đầu sách |
| 22 | SoLuongDauTapChi | INT | | | Số lượng đầu tạp chí |
| 23 | SoLuongDauSachDienTu | INT | | | Số lượng đầu sách điện tử |
| 24 | SoLuongDauTapChiDienTu | INT | | | Số lượng đầu tạp chí điện tử |
| 25 | SoDauSachDienTuCoTruyCapTrucTuyen | INT | | | Số đầu sách điện tử có truy cập trực tuyến |
| 26 | SoDauSachCoBanIn | INT | | | Số đầu sách có bản in |
| 27 | SoBanSachInCoTheMuonTrucTiep | INT | | | Số bản sách in có thể mượn trực tiếp |

### Indexes

- `IX_TVTTHL_MaThuVien`
- `IX_TVTTHL_MaTinhTrangCSVC`

---
*Cập nhật lần cuối: 23/01/2026*