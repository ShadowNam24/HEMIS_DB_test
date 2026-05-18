# Views PostgreSQL - Module Cơ sở vật chất

Tài liệu mô tả các PostgreSQL Views để đọc và hiển thị dữ liệu cơ sở vật chất.

> [!NOTE]
> Tất cả Views đều hiển thị dữ liệu như file import mẫu (excel).

---

## Tổng quan Views

| # | View | Sheet | Mô tả |
|---|------|-------|-------|
| 1 | [V_DatDai](#i-v_datdai) | DATDAI | Cơ sở vật chất và trang thiết bị đất đai |
| 2 | [V_ToaNha](#ii-v_toanha) | TOANHA | Danh sách tòa nhà |
| 3 | [V_PhongHocGiangDuongHoiTruong](#iii-v_phonghocgiangduonghoitruong) | PHGDHT | Phòng học, giảng đường, hội trường |
| 4 | [V_KyTucXa](#iv-v_kytucxa) | KTX | Kí túc xá |
| 5 | [V_CongTrinhCoSoVatChat](#v-v_congtrinhcosovatchat) | CTK | Công trình cơ sở vật chất |
| 6 | [V_PhongThiNghiem](#vi-v_phongthinghiem) | PTN | Phòng thí nghiệm |
| 7 | [V_PhongXuongThucHanh](#vii-v_phongxuongthuchanh) | XTH | Phòng/Xưởng thực hành |
| 8 | [V_ThietBiPhongThiNghiemThucHanh](#viii-v_thietbiphongthinghiemthuchanh) | TBIPTN | Thiết bị phòng thí nghiệm/thực hành trên 500 triệu đồng |
| 9 | [V_ThuVienTrungTamHocLieu](#ix-v_thuvientrungtamhoclieu) | THUVIEN | Thư viện trung tâm học liệu |

---

## I. [V_DatDai](../views/V_DatDai.sql)

Hiển thị thông tin đất đai.

```sql
SELECT * FROM V_DatDai;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | MaGiayChungNhanQuyenSoHuu | VARCHAR | Mã giấy chứng nhận quyền sở hữu |
| 3 | DienTichDat | DECIMAL | Diện tích đất (m2) |
| 4 | HinhThucSoHuu | VARCHAR | Hình thức sử dụng |
| 5 | TenNguoiSoHuu | VARCHAR | Tên người/đơn vị/cơ quan sở hữu |
| 6 | MinhChungQuyenSoHuu | VARCHAR | Minh chứng quyền sở hữu đất đai |
| 7 | MucDichSuDungDat | VARCHAR | Mục đích sử dụng đất |
| 8 | NamBatDauSuDung | INT | Năm bắt đầu sử dụng của khu đất |
| 9 | ThoiGianSuDung | INT | Thời gian sử dụng của khu đất |
| 10 | DienTichDatDaSuDung | DECIMAL | Diện tích đất đã sử dụng (m2) |
| 11 | TinhTrangSuDung | VARCHAR | Tình trạng sử dụng |
| 12 | NgayChuyenTrangThai | VARCHAR | Ngày chuyển trạng thái |
| 13 | TinhThanhPho | VARCHAR | Tỉnh/Thành phố |
| 14 | XaPhuong | VARCHAR | Xã/Phường |
| 15 | DiaChi | VARCHAR | Địa chỉ |

---

## II. [V_ToaNha](../views/V_ToaNha.sql)

Hiển thị danh sách tòa nhà.

```sql
SELECT * FROM V_ToaNha;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | MaToaNha | VARCHAR | Mã tòa nhà |
| 3 | TenToaNha | VARCHAR | Tên tòa nhà |
| 4 | DienTichXayDung | DECIMAL | Diện tích xây dựng |
| 5 | TongDienTichSanXayDung | DECIMAL | Tổng diện tích sàn xây dựng |
| 6 | SoTang | INT | Số tầng |
| 7 | NamDuaVaoSuDung | INT | Năm đưa vào sử dụng |
| 8 | HinhThucSoHuu | VARCHAR | Hình thức sở hữu |
| 9 | DiaChi | VARCHAR | Địa chỉ |
| 10 | TinhTrangSuDung | VARCHAR | Tình trạng sử dụng |
| 11 | NgayChuyenTrangThai | VARCHAR | Ngày chuyển trạng thái |

---

## III. [V_PhongHocGiangDuongHoiTruong](../views/V_PhongHocGiangDuongHoiTruong.sql)

Hiển thị thông tin phòng học, giảng đường, hội trường.

```sql
SELECT * FROM V_PhongHocGiangDuongHoiTruong;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | MaPhongHocGiangDuongHoiTruong | VARCHAR | Mã phòng học, giảng đường, hội trường |
| 3 | TenPhongHocGiangDuongHoiTruong | VARCHAR | Tên phòng, giảng đường, hội trường |
| 4 | DienTich | DECIMAL | Diện tích |
| 5 | HinhThucSoHuu | VARCHAR | Hình thức sở hữu |
| 6 | QuyMoChoNgoi | INT | Quy mô chỗ ngồi |
| 7 | TinhTrangCSVC | VARCHAR | Tình trạng CSVC |
| 8 | PhanLoai | VARCHAR | Phân loại |
| 9 | LoaiPhongHoc | VARCHAR | Loại phòng học |
| 10 | LoaiDeAn | VARCHAR | Loại đề án |
| 11 | NamDuaVaoSuDung | INT | Năm đưa vào sử dụng |
| 12 | TinhTrangSuDung | VARCHAR | Tình trạng sử dụng |
| 13 | NgayChuyenTrangThai | VARCHAR | Ngày chuyển trạng thái |
| 14 | DiaChi | VARCHAR | Địa chỉ |

---

## IV. [V_KyTucXa](../views/V_KyTucXa.sql)

Hiển thị thông tin kí túc xá.

```sql
SELECT * FROM V_KyTucXa;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | MaKyTucXa | VARCHAR | Mã ký túc xá |
| 3 | HinhThucSoHuu | VARCHAR | Hình thức sở hữu |
| 4 | TongSoChoO | INT | Tổng số chỗ ở KTX |
| 5 | TongDienTich | DECIMAL | Tổng diện tích |
| 6 | TinhTrangCSVC | VARCHAR | Tình trạng CSVC |
| 7 | SoPhongOChoSinhVien | INT | Số phòng ở cho sinh viên |
| 8 | NamDuaVaoSuDung | INT | Năm đưa vào sử dụng |
| 9 | TinhTrangSuDung | VARCHAR | Tình trạng sử dụng |
| 10 | NgayChuyenTrangThai | VARCHAR | Ngày chuyển trạng thái |
| 11 | DiaChi | VARCHAR | Địa chỉ |

---

## V. [V_CongTrinhCoSoVatChat](../views/V_CongTrinhCoSoVatChat.sql)

Hiển thị thông tin công trình cơ sở vật chất.

```sql
SELECT * FROM V_CongTrinhCoSoVatChat;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | MaCongTrinh | VARCHAR | Mã công trình |
| 3 | TenCongTrinh | VARCHAR | Tên công trình |
| 4 | LoaiCongTrinh | VARCHAR | Loại công trình |
| 5 | MucDichSuDung | VARCHAR | Mục đích sử dụng |
| 6 | DoiTuongSuDung | VARCHAR | Đối tượng sử dụng |
| 7 | DienTichSanXayDung | DECIMAL | Diện tích sàn xây dựng |
| 8 | VonBanDau | DECIMAL | Vốn ban đầu |
| 9 | VonDauTu | DECIMAL | Vốn đầu tư |
| 10 | TinhTrangCSVC | VARCHAR | Tình trạng CSVC |
| 11 | HinhThucSoHuu | VARCHAR | Hình thức sở hữu |
| 12 | TenCongTrinhTrongNha | VARCHAR | Công trình CSVC trong nhà |
| 13 | SoPhongOCongVuChoCBGD | INT | Số phòng ở công vụ cho cán bộ giảng dạy |
| 14 | SoChoOChoCBGD | INT | Số chỗ ở cho cán bộ giảng dạy |
| 15 | NamDuaVaoSuDung | INT | Năm đưa vào sử dụng |
| 16 | TinhTrangSuDung | VARCHAR | Tình trạng sử dụng |
| 17 | NgayChuyenTrangThai | VARCHAR | Ngày chuyển trạng thái |
| 18 | DiaChi | VARCHAR | Địa chỉ |

---

## VI. [V_PhongThiNghiem](../views/V_PhongThiNghiem.sql)

Hiển thị thông tin phòng thí nghiệm.

```sql
SELECT * FROM V_PhongThiNghiem;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | MaCongTrinhCSVC | VARCHAR | Mã công trình CSVC |
| 3 | LoaiPhongThiNghiem | VARCHAR | Loại phòng thí nghiệm |
| 4 | PhucVuNganh | VARCHAR | Phục vụ ngành |
| 5 | MucDoDapUngNhuCauNCKH | VARCHAR | Mức độ đáp ứng nhu cầu NCKH |
| 6 | NamDuaVaoSuDung | INT | Năm đưa vào sử dụng |

---

## VII. [V_PhongXuongThucHanh](../views/V_PhongXuongThucHanh.sql)

Hiển thị thông tin phòng/xưởng thực hành.

```sql
SELECT * FROM V_PhongXuongThucHanh;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | MaCongTrinhCSVC | VARCHAR | Mã công trình CSVC |
| 3 | PhucVuNganh | VARCHAR | Phục vụ ngành |
| 4 | MucDoDapUngNhuCauNCKH | VARCHAR | Mức độ đáp ứng nhu cầu NCKH |
| 5 | NamDuaVaoSuDung | INT | Năm đưa vào sử dụng |

---

## VIII. [V_ThietBiPhongThiNghiemThucHanh](../views/V_ThietBiPhongThiNghiemThucHanh.sql)

Hiển thị thông tin thiết bị phòng thí nghiệm/thực hành trên 500 triệu đồng.

```sql
SELECT * FROM V_ThietBiPhongThiNghiemThucHanh;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | MaThietBi | VARCHAR | Mã thiết bị |
| 3 | MaCongTrinhCSVC | VARCHAR | Mã công trình CSVC |
| 4 | TenThietBi | VARCHAR | Tên thiết bị |
| 5 | NamSanXuat | INT | Năm sản xuất |
| 6 | XuatXu | VARCHAR | Xuất xứ |
| 7 | HangSanXuat | VARCHAR | Hãng sản xuất |
| 8 | SoLuongThietBiCungLoai | INT | Số lượng thiết bị cùng loại |
| 9 | NamDuaVaoSuDung | INT | Năm đưa vào sử dụng |
| 10 | TinhTrangSuDung | VARCHAR | Tình trạng sử dụng |
| 11 | NgayChuyenTrangThai | VARCHAR | Ngày chuyển trạng thái |

---

## IX. [V_ThuVienTrungTamHocLieu](../views/V_ThuVienTrungTamHocLieu.sql)

Hiển thị thông tin thư viện trung tâm học liệu.

```sql
SELECT * FROM V_ThuVienTrungTamHocLieu;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | MaThuvienVaTrungTamHocLieu | VARCHAR | Mã thư viện và trung tâm học liệu |
| 3 | TenThuvienVaTrungTamHocLieu | VARCHAR | Tên thư viện và trung tâm học liệu |
| 4 | NamDuaVaoSuDung | INT | Năm đưa vào sử dụng |
| 5 | DienTich | DECIMAL | Diện tích |
| 6 | DienTichPhongDoc | DECIMAL | Diện tích phòng đọc |
| 7 | SoPhongDoc | INT | Số phòng đọc |
| 8 | SoLuongMayTinh | INT | Số lượng máy tính |
| 9 | SoLuongChoNgoiDocSach | INT | Số lượng chỗ ngồi đọc sách |
| 10 | SoLuongSach | INT | Số lượng sách |
| 11 | SoLuongTapChi | INT | Số lượng tạp chí |
| 12 | SoLuongSachDienTu | INT | Số lượng sách điện tử |
| 13 | SoLuongTapChiDienTu | INT | Số lượng tạp chí điện tử |
| 14 | SoLuongThuVienLienKetTrongNuoc | INT | Số lượng thư viện liên kết trong nước |
| 15 | SoLuongThuVienDienTuLienKetNuocNgoai | INT | Số lượng thư viện điện tử liên kết nước ngoài |
| 16 | TinhTrangCSVC | VARCHAR | Tình trạng CSVC |
| 17 | HinhThucSoHuu | VARCHAR | Hình thức sở hữu |
| 18 | SoLuongDauSach | INT | Số lượng đầu sách |
| 19 | SoLuongDauTapChi | INT | Số lượng đầu tạp chí |
| 20 | SoLuongDauSachDienTu | INT | Số lượng đầu sách điện tử |
| 21 | SoLuongDauTapChiDienTu | INT | Số lượng đầu tạp chí điện tử |
| 22 | TinhTrangSuDung | VARCHAR | Tình trạng sử dụng |
| 23 | NgayChuyenTrangThai | VARCHAR | Ngày chuyển trạng thái |
| 24 | SoDauSachDienTuCoTruyCapTrucTuyen | INT | Số đầu sách điện tử có truy cập trực tuyến |
| 25 | SoDauSachCoBanIn | INT | Số đầu sách có bản in |
| 26 | SoBanSachInCoTheMuonTrucTiep | INT | Số bản sách in có thể mượn trực tiếp |
| 27 | DiaChi | VARCHAR | Địa chỉ |

---
*Cập nhật lần cuối: 19/01/2026*