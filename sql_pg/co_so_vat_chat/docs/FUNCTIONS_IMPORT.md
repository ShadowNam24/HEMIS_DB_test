# Functions Import PostgreSQL - Module Cơ sở vật chất

Tài liệu chi tiết về các hàm Import dữ liệu cho module Cơ sở vật chất.

## Tổng quan

| # | Function | Sheet | Mô tả |
|---|----------|-------|-------|
| 1 | [FN_Import_DatDai](#i-fn_import_datdai) | DATDAI | Import thông tin đất đai |
| 2 | [FN_Import_ToaNha](#ii-fn_import_toanha) | TOANHA | Import danh sách tòa nhà |
| 3 | [FN_Import_PhongHocGiangDuongHoiTruong](#iii-fn_import_phonghocgiangduonghoitruong) | PHGDHT | Import phòng học, giảng đường, hội trường |
| 4 | [FN_Import_KyTucXa](#iv-fn_import_kytucxa) | KTX | Import kí túc xá |
| 5 | [FN_Import_CongTrinhCoSoVatChat](#v-fn_import_congtrinhcosovatchat) | CTK | Import công trình cơ sở vật chất |
| 6 | [FN_Import_PhongThiNghiem](#vi-fn_import_phongthinghiem) | PTN | Import phòng thí nghiệm |
| 7 | [FN_Import_PhongXuongThucHanh](#vii-fn_import_phongxuongthuchanh) | XTH | Import phòng/xưởng thực hành |
| 8 | [FN_Import_ThietBiPhongThiNghiemThucHanh](#viii-fn_import_thietbiphongthinghiemthuchanh) | TBIPTN | Import thiết bị phòng thí nghiệm/thực hành |
| 9 | [FN_Import_ThuVienTrungTamHocLieu](#ix-fn_import_thuvientrungtamhoclieu) | THUVIEN | Import thư viện trung tâm học liệu |

---

## I. [FN_Import_DatDai](../functions/import/FN_Import_DatDai.sql)

### Mô tả

Hàm import hoặc cập nhật thông tin đất đai. Kiểm tra trùng lặp theo `MaGiayChungNhanQuyenSoHuu`.

### Tham số

| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_MaGiayChungNhanQuyenSoHuu` | VARCHAR(50) | Có | | Mã giấy chứng nhận quyền sở hữu |
| 2 | `p_DienTichDat` | DECIMAL(18,2) | Có | | Diện tích đất (m2) |
| 3 | `p_MaHinhThucSuDung` | INT | | [`DM_HinhThucSuDung(Ma)`](../../danh_muc/tables/DM_HinhThucSuDung.sql) | Mã hình thức sử dụng |
| 4 | `p_TenNguoiSoHuu` | VARCHAR(255) | | | Tên người sở hữu |
| 5 | `p_MinhChungQuyenSoHuu` | VARCHAR(255) | | | Minh chứng quyền sở hữu |
| 6 | `p_MaMucDichSuDungDat` | INT | | [`DM_MucDichSuDungDat(Ma)`](../../danh_muc/tables/DM_MucDichSuDungDat.sql) | Mã mục đích sử dụng đất |
| 7 | `p_NamBatDauSuDung` | INT | | | Năm bắt đầu sử dụng |
| 8 | `p_ThoiGianSuDung` | INT | | | Thời gian sử dụng |
| 9 | `p_DienTichDatDaSuDung` | DECIMAL(18,2) | | | Diện tích đất đã sử dụng (m2) |
| 10 | `p_MaTinhTrangSuDung` | INT | | [`DM_TrangThaiSuDungCSVC(Ma)`](../../danh_muc/tables/DM_TrangThaiSuDungCSVC.sql) | Mã tình trạng sử dụng |
| 11 | `p_NgayChuyenTrangThai` | VARCHAR(10) | | | Ngày chuyển trạng thái |
| 12 | `p_MaTinhThanhPho` | INT | | [`DM_TinhThanhPho(ID)`](../../danh_muc/tables/DM_TinhThanhPho.sql) | Mã tỉnh/thành phố |
| 13 | `p_MaXaPhuong` | INT | | [`DM_XaPhuong(ID)`](../../danh_muc/tables/DM_XaPhuong.sql) | Mã xã/phường |
| 14 | `p_DiaChi` | VARCHAR(255) | | | Địa chỉ |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi `DatDai` |

---

## II. [FN_Import_ToaNha](../functions/import/FN_Import_ToaNha.sql)

### Mô tả

Hàm import hoặc cập nhật thông tin tòa nhà. Kiểm tra trùng lặp theo `MaToaNha`.

### Tham số

| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_MaToaNha` | VARCHAR(50) | Có | | Mã tòa nhà |
| 2 | `p_TenToaNha` | VARCHAR(255) | Có | | Tên tòa nhà |
| 3 | `p_DienTichXayDung` | DECIMAL(18,2) | Có | | Diện tích xây dựng |
| 4 | `p_TongDienTichSanXayDung` | DECIMAL(18,2) | Có | | Tổng diện tích sàn xây dựng |
| 5 | `p_SoTang` | INT | Có | | Số tầng |
| 6 | `p_NamDuaVaoSuDung` | INT | Có | | Năm đưa vào sử dụng |
| 7 | `p_MaHinhThucSoHuu` | INT | Có | [`DM_HinhThucSoHuu(Ma)`](../../danh_muc/tables/DM_HinhThucSoHuu.sql) | Mã hình thức sở hữu |
| 8 | `p_DiaChi` | VARCHAR(255) | Có | | Địa chỉ |
| 9 | `p_MaTinhTrangSuDung` | INT | Có | [`DM_TrangThaiSuDungCSVC(Ma)`](../../danh_muc/tables/DM_TrangThaiSuDungCSVC.sql) | Mã tình trạng sử dụng |
| 10 | `p_NgayChuyenTrangThai` | VARCHAR(10) | | | Ngày chuyển trạng thái |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi `ToaNha` |

---

## III. [FN_Import_PhongHocGiangDuongHoiTruong](../functions/import/FN_Import_PhongHocGiangDuongHoiTruong.sql)

### Mô tả

Hàm import hoặc cập nhật thông tin phòng học, giảng đường, hội trường. Kiểm tra trùng lặp theo `MaPhongHocGiangDuongHoiTruong`.

### Tham số

| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_MaPhongHocGiangDuongHoiTruong` | VARCHAR(50) | Có | | Mã phòng học, giảng đường, hội trường |
| 2 | `p_TenPhongHocGiangDuongHoiTruong` | VARCHAR(255) | Có | | Tên phòng học, giảng đường, hội trường |
| 3 | `p_DienTich` | DECIMAL(18,2) | Có | | Diện tích |
| 4 | `p_MaHinhThucSoHuu` | INT | Có | [`DM_HinhThucSoHuu(Ma)`](../../danh_muc/tables/DM_HinhThucSoHuu.sql) | Mã hình thức sở hữu |
| 5 | `p_NamDuaVaoSuDung` | INT | | | Năm đưa vào sử dụng |
| 6 | `p_DiaChi` | VARCHAR(255) | | | Địa chỉ |
| 7 | `p_MaTinhTrangSuDung` | INT | Có | [`DM_TrangThaiSuDungCSVC(Ma)`](../../danh_muc/tables/DM_TrangThaiSuDungCSVC.sql) | Mã tình trạng sử dụng |
| 8 | `p_NgayChuyenTrangThai` | VARCHAR(10) | | | Ngày chuyển trạng thái |
| 9 | `p_QuyMoChoNgoi` | INT | Có | | Quy mô chỗ ngồi |
| 10 | `p_MaTinhTrangCSVC` | INT | Có | [`DM_TinhTrangCSVC(Ma)`](../../danh_muc/tables/DM_TinhTrangCSVC.sql) | Mã tình trạng CSVC |
| 11 | `p_MaPhanLoaiCSVC` | INT | Có | [`DM_PhanLoaiCSVC(Ma)`](../../danh_muc/tables/DM_PhanLoaiCSVC.sql) | Mã phân loại |
| 12 | `p_MaLoaiPhongHoc` | INT | | [`DM_LoaiPhongHoc(Ma)`](../../danh_muc/tables/DM_LoaiPhongHoc.sql) | Mã loại phòng học |
| 13 | `p_MaLoaiDeAnChuongTrinh` | INT | Có | [`DM_LoaiDeAnChuongTrinh(Ma)`](../../danh_muc/tables/DM_LoaiDeAnChuongTrinh.sql) | Mã loại đề án |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi `PhongHocGiangDuongHoiTruong` |

---

## IV. [FN_Import_KyTucXa](../functions/import/FN_Import_KyTucXa.sql)

### Mô tả

Hàm import hoặc cập nhật thông tin kí túc xá. Kiểm tra trùng lặp theo `MaKyTucXa`.

### Tham số

| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_MaKyTucXa` | VARCHAR(50) | Có | | Mã ký túc xá |
| 2 | `p_MaHinhThucSoHuu` | INT | Có | [`DM_HinhThucSoHuu(Ma)`](../../danh_muc/tables/DM_HinhThucSoHuu.sql) | Mã hình thức sở hữu |
| 3 | `p_NamDuaVaoSuDung` | INT | | | Năm đưa vào sử dụng |
| 4 | `p_DiaChi` | VARCHAR(255) | | | Địa chỉ |
| 5 | `p_MaTinhTrangSuDung` | INT | Có | [`DM_TrangThaiSuDungCSVC(Ma)`](../../danh_muc/tables/DM_TrangThaiSuDungCSVC.sql) | Mã tình trạng sử dụng |
| 6 | `p_NgayChuyenTrangThai` | VARCHAR(10) | | | Ngày chuyển trạng thái |
| 7 | `p_TongSoChoO` | INT | Có | | Tổng số chỗ ở KTX |
| 8 | `p_TongDienTich` | DECIMAL(18,2) | Có | | Tổng diện tích |
| 9 | `p_MaTinhTrangCSVC` | INT | Có | [`DM_TinhTrangCSVC(Ma)`](../../danh_muc/tables/DM_TinhTrangCSVC.sql) | Mã tình trạng CSVC |
| 10 | `p_SoPhongO` | INT | Có | | Số phòng ở cho sinh viên |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi `KyTucXa` |

---

## V. [FN_Import_CongTrinhCoSoVatChat](../functions/import/FN_Import_CongTrinhCoSoVatChat.sql)

### Mô tả

Hàm import hoặc cập nhật thông tin công trình cơ sở vật chất. Kiểm tra trùng lặp theo `MaCongTrinh`.

### Tham số

| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_MaCongTrinh` | VARCHAR(50) | Có | | Mã công trình |
| 2 | `p_TenCongTrinh` | VARCHAR(255) | Có | | Tên công trình |
| 3 | `p_MaLoaiCongTrinhCSVC` | INT | Có | [`DM_LoaiCongTrinhCSVC(Ma)`](../../danh_muc/tables/DM_LoaiCongTrinhCSVC.sql) | Mã loại công trình |
| 4 | `p_MaMucDichSuDungCSVC` | INT | Có | [`DM_MucDichSuDungCSVC(Ma)`](../../danh_muc/tables/DM_MucDichSuDungCSVC.sql) | Mã mục đích sử dụng |
| 5 | `p_DoiTuongSuDung` | VARCHAR(255) | | | Đối tượng sử dụng |
| 6 | `p_DienTichSanXayDung` | DECIMAL(18,2) | Có | | Diện tích sàn xây dựng |
| 7 | `p_NamDuaVaoSuDung` | INT | | | Năm đưa vào sử dụng |
| 8 | `p_DiaChi` | VARCHAR(255) | | | Địa chỉ |
| 9 | `p_MaTinhTrangSuDung` | INT | Có | [`DM_TrangThaiSuDungCSVC(Ma)`](../../danh_muc/tables/DM_TrangThaiSuDungCSVC.sql) | Mã tình trạng sử dụng |
| 10 | `p_NgayChuyenTrangThai` | VARCHAR(10) | | | Ngày chuyển trạng thái |
| 11 | `p_VonBanDau` | DECIMAL(18,2) | | | Vốn ban đầu |
| 12 | `p_VonDauTu` | DECIMAL(18,2) | | | Vốn đầu tư |
| 13 | `p_MaTinhTrangCSVC` | INT | Có | [`DM_TinhTrangCSVC(Ma)`](../../danh_muc/tables/DM_TinhTrangCSVC.sql) | Mã tình trạng CSVC |
| 14 | `p_MaHinhThucSoHuu` | INT | Có | [`DM_HinhThucSoHuu(Ma)`](../../danh_muc/tables/DM_HinhThucSoHuu.sql) | Mã hình thức sở hữu |
| 15 | `p_MaLuaChon_CongTrinhTrongNha` | INT | | [`DM_LuaChon(Ma)`](../../danh_muc/tables/DM_LuaChon.sql) | Mã công trình CSVC trong nhà |
| 16 | `p_SoPhongOCongVuChoCBGD` | INT | | | Số phòng ở công vụ cho cán bộ giảng dạy |
| 17 | `p_SoChoOChoCBGD` | INT | | | Số chỗ ở cho cán bộ giảng dạy |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi `CongTrinhCoSoVatChat` |

---

## VI. [FN_Import_PhongThiNghiem](../functions/import/FN_Import_PhongThiNghiem.sql)

### Mô tả

Hàm import hoặc cập nhật thông tin phòng thí nghiệm. Kiểm tra trùng lặp theo `MaCongTrinhCSVC`.

### Tham số

| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_MaCongTrinhCSVC` | VARCHAR(50) | Có | [`CongTrinhCoSoVatChat(MaCongTrinh)`](../tables/CongTrinhCoSoVatChat.sql) | Mã công trình CSVC |
| 2 | `p_MaLoaiPhongThiNghiem` | INT | Có | [`DM_LoaiPhongThiNghiem(Ma)`](../../danh_muc/tables/DM_LoaiPhongThiNghiem.sql) | Mã loại phòng thí nghiệm |
| 3 | `p_MaLinhVucDaoTao` | INT | | [`DM_LinhVucDaoTao(Ma)`](../../danh_muc/tables/DM_LinhVucDaoTao.sql) | Mã phục vụ ngành |
| 4 | `p_MucDoDapUngNhuCauNCKH` | VARCHAR(255) | | | Mức độ đáp ứng nhu cầu NCKH |
| 5 | `p_NamDuaVaoSuDung` | INT | | | Năm đưa vào sử dụng |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi `PhongThiNghiem` |

---

## VII. [FN_Import_PhongXuongThucHanh](../functions/import/FN_Import_PhongXuongThucHanh.sql)

### Mô tả

Hàm import hoặc cập nhật thông tin phòng/xưởng thực hành. Kiểm tra trùng lặp theo `MaCongTrinhCSVC`.

### Tham số

| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_MaCongTrinhCSVC` | VARCHAR(50) | Có | [`CongTrinhCoSoVatChat(MaCongTrinh)`](../tables/CongTrinhCoSoVatChat.sql) | Mã công trình CSVC |
| 2 | `p_MaLinhVucDaoTao` | INT | Có | [`DM_LinhVucDaoTao(Ma)`](../../danh_muc/tables/DM_LinhVucDaoTao.sql) | Mã lĩnh vực đào tạo |
| 3 | `p_MucDoDapUngNhuCauNCKH` | VARCHAR(255) | | | Mức độ đáp ứng nhu cầu NCKH |
| 4 | `p_NamDuaVaoSuDung` | INT | | | Năm đưa vào sử dụng |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi `PhongXuongThucHanh` |

---

## VIII. [FN_Import_ThietBiPhongThiNghiemThucHanh](../functions/import/FN_Import_ThietBiPhongThiNghiemThucHanh.sql)

### Mô tả

Hàm import hoặc cập nhật thông tin thiết bị phòng thí nghiệm/thực hành. Kiểm tra trùng lặp theo `MaThietBi`.

### Tham số

| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_MaThietBi` | VARCHAR(50) | Có | | Mã thiết bị |
| 2 | `p_MaCongTrinhCSVC` | VARCHAR(50) | Có | [`CongTrinhCoSoVatChat(MaCongTrinh)`](../tables/CongTrinhCoSoVatChat.sql) | Mã công trình CSVC |
| 3 | `p_TenThietBi` | VARCHAR(255) | Có | | Tên thiết bị |
| 4 | `p_SoLuongThietBiCungLoai` | INT | | | Số lượng thiết bị cùng loại |
| 5 | `p_NamDuaVaoSuDung` | INT | | | Năm đưa vào sử dụng |
| 6 | `p_MaTinhTrangSuDung` | INT | Có | [`DM_TrangThaiSuDungCSVC(Ma)`](../../danh_muc/tables/DM_TrangThaiSuDungCSVC.sql) | Mã tình trạng sử dụng |
| 7 | `p_NgayChuyenTrangThai` | VARCHAR(10) | | | Ngày chuyển trạng thái |
| 8 | `p_NamSanXuat` | INT | | | Năm sản xuất |
| 9 | `p_MaQuocTich` | VARCHAR(10) | | [`DM_QuocTich(Ma)`](../../danh_muc/tables/DM_QuocTich.sql) | Mã xuất xứ |
| 10 | `p_HangSanXuat` | VARCHAR(255) | | | Hãng sản xuất |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi `ThietBiPhongThiNghiemThucHanh` |

---

## IX. [FN_Import_ThuVienTrungTamHocLieu](../functions/import/FN_Import_ThuVienTrungTamHocLieu.sql)

### Mô tả

Hàm import hoặc cập nhật thông tin thư viện trung tâm học liệu. Kiểm tra trùng lặp theo `MaThuvienVaTrungTamHocLieu`.

### Tham số

| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_MaThuvienVaTrungTamHocLieu` | VARCHAR(50) | Có | | Mã thư viện và trung tâm học liệu |
| 2 | `p_TenThuvienVaTrungTamHocLieu` | VARCHAR(255) | Có | | Tên thư viện và trung tâm học liệu |
| 3 | `p_NamDuaVaoSuDung` | INT | | | Năm đưa vào sử dụng |
| 4 | `p_DiaChi` | VARCHAR(255) | | | Địa chỉ |
| 5 | `p_MaTinhTrangSuDung` | INT | Có | [`DM_TrangThaiSuDungCSVC(Ma)`](../../danh_muc/tables/DM_TrangThaiSuDungCSVC.sql) | Mã tình trạng sử dụng |
| 6 | `p_NgayChuyenTrangThai` | VARCHAR(10) | | | Ngày chuyển trạng thái |
| 7 | `p_DienTich` | DECIMAL(18,2) | | | Diện tích |
| 8 | `p_DienTichPhongDoc` | DECIMAL(18,2) | | | Diện tích phòng đọc |
| 9 | `p_SoPhongDoc` | INT | | | Số phòng đọc |
| 10 | `p_SoLuongMayTinh` | INT | | | Số lượng máy tính |
| 11 | `p_SoLuongChoNgoiDocSach` | INT | | | Số lượng chỗ ngồi đọc sách |
| 12 | `p_MaTinhTrangCSVC` | INT | Có | [`DM_TinhTrangCSVC(Ma)`](../../danh_muc/tables/DM_TinhTrangCSVC.sql) | Mã tình trạng CSVC |
| 13 | `p_MaHinhThucSoHuu` | INT | Có | [`DM_HinhThucSoHuu(Ma)`](../../danh_muc/tables/DM_HinhThucSoHuu.sql) | Mã hình thức sở hữu |
| 14 | `p_SoLuongSach` | INT | | | Số lượng sách |
| 15 | `p_SoLuongTapChi` | INT | | | Số lượng tạp chí |
| 16 | `p_SoLuongSachDienTu` | INT | | | Số lượng sách điện tử |
| 17 | `p_SoLuongTapChiDienTu` | INT | | | Số lượng tạp chí điện tử |
| 18 | `p_SoLuongThuVienLienKetTrongNuoc` | INT | | | Số lượng thư viện liên kết trong nước |
| 19 | `p_SoLuongThuVienDienTuLienKetNuocNgoai` | INT | | | Số lượng thư viện điện tử liên kết nước ngoài |
| 20 | `p_SoLuongDauSach` | INT | | | Số lượng đầu sách |
| 21 | `p_SoLuongDauTapChi` | INT | | | Số lượng đầu tạp chí |
| 22 | `p_SoLuongDauSachDienTu` | INT | | | Số lượng đầu sách điện tử |
| 23 | `p_SoLuongDauTapChiDienTu` | INT | | | Số lượng đầu tạp chí điện tử |
| 24 | `p_SoDauSachDienTuCoTruyCapTrucTuyen` | INT | | | Số đầu sách điện tử có truy cập trực tuyến |
| 25 | `p_SoDauSachCoBanIn` | INT | | | Số đầu sách có bản in |
| 26 | `p_SoBanSachInCoTheMuonTrucTiep` | INT | | | Số bản sách in có thể mượn trực tiếp |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi `ThuVienTrungTamHocLieu` |

---
*Cập nhật lần cuối: 23/01/2026*