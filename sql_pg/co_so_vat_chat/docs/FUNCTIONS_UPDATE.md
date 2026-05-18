# Functions Update PostgreSQL - Module Cơ sở vật chất

Tài liệu chi tiết về các hàm Update dữ liệu cho module Cơ sở vật chất.
Các hàm Update thường yêu cầu ID của bản ghi cần cập nhật và các tham số tùy chọn tương ứng với các trường dữ liệu. Nếu tham số được truyền vào là `NULL` (hoặc rỗng đối với chuỗi), giá trị cũ trong cơ sở dữ liệu sẽ được giữ nguyên (không thay đổi).

## Tổng quan

| # | Function | Sheet | Mô tả |
|---|----------|-------|-------|
| 1 | [FN_Update_DatDai](#i-fn_update_datdai) | DATDAI | Cập nhật thông tin đất đai |
| 2 | [FN_Update_ToaNha](#ii-fn_update_toanha) | TOANHA | Cập nhật danh sách tòa nhà |
| 3 | [FN_Update_PhongHocGiangDuongHoiTruong](#iii-fn_update_phonghocgiangduonghoitruong) | PHGDHT | Cập nhật phòng học, giảng đường, hội trường |
| 4 | [FN_Update_KyTucXa](#iv-fn_update_kytucxa) | KTX | Cập nhật ký túc xá |
| 5 | [FN_Update_CongTrinhCoSoVatChat](#v-fn_update_congtrinhcosovatchat) | CTK | Cập nhật công trình cơ sở vật chất |
| 6 | [FN_Update_PhongThiNghiem](#vi-fn_update_phongthinghiem) | PTN | Cập nhật phòng thí nghiệm |
| 7 | [FN_Update_PhongXuongThucHanh](#vii-fn_update_phongxuongthuchanh) | XTH | Cập nhật phòng/xưởng thực hành |
| 8 | [FN_Update_ThietBiPhongThiNghiemThucHanh](#viii-fn_update_thietbiphongthinghiemthuchanh) | TBIPTN | Cập nhật thiết bị phòng thí nghiệm/thực hành |
| 9 | [FN_Update_ThuVienTrungTamHocLieu](#ix-fn_update_thuvientrungtamhoclieu) | THUVIEN | Cập nhật thư viện trung tâm học liệu |

---

## I. [FN_Update_DatDai](../functions/update/FN_Update_DatDai.sql)

### Mô tả

Hàm cập nhật thông tin đất đai theo ID.

### Tham số

| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần cập nhật |
| 2 | `p_MaGiayChungNhanQuyenSoHuu` | VARCHAR(50) | | | Mã giấy chứng nhận quyền sở hữu |
| 3 | `p_DienTichDat` | DECIMAL(18,2) | | | Diện tích đất (m2) |
| 4 | `p_MaHinhThucSoHuu` | INT | | [`DM_HinhThucSoHuu(Ma)`](../../danh_muc/tables/DM_HinhThucSoHuu.sql) | Mã hình thức sở hữu |
| 5 | `p_TenNguoiSoHuu` | VARCHAR(255) | | | Tên người sở hữu |
| 6 | `p_MinhChungQuyenSoHuu` | VARCHAR(255) | | | Minh chứng quyền sở hữu |
| 7 | `p_MaMucDichSuDungDat` | INT | | [`DM_MucDichSuDungDat(Ma)`](../../danh_muc/tables/DM_MucDichSuDungDat.sql) | Mã mục đích sử dụng đất |
| 8 | `p_NamBatDauSuDung` | INT | | | Năm bắt đầu sử dụng |
| 9 | `p_ThoiGianSuDung` | INT | | | Thời gian sử dụng |
| 10 | `p_DienTichDatDaSuDung` | DECIMAL(18,2) | | | Diện tích đất đã sử dụng (m2) |
| 11 | `p_MaTinhTrangSuDung` | INT | | [`DM_TrangThaiSuDungCSVC(Ma)`](../../danh_muc/tables/DM_TrangThaiSuDungCSVC.sql) | Mã tình trạng sử dụng |
| 12 | `p_NgayChuyenTrangThai` | VARCHAR(10) | | | Ngày chuyển trạng thái |
| 13 | `p_MaTinhThanhPho` | INT | | [`DM_TinhThanhPho(ID)`](../../danh_muc/tables/DM_TinhThanhPho.sql) | Mã tỉnh/thành phố |
| 14 | `p_MaXaPhuong` | INT | | [`DM_XaPhuong(ID)`](../../danh_muc/tables/DM_XaPhuong.sql) | Mã xã/phường |
| 15 | `p_DiaChi` | VARCHAR(255) | | | Địa chỉ |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `UPDATED`, `NOT_FOUND` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi `DatDai` |

---

## II. [FN_Update_ToaNha](../functions/update/FN_Update_ToaNha.sql)

### Mô tả

Hàm cập nhật thông tin tòa nhà theo ID.

### Tham số

| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần cập nhật |
| 2 | `p_MaToaNha` | VARCHAR(50) | | | Mã tòa nhà |
| 3 | `p_TenToaNha` | VARCHAR(255) | | | Tên tòa nhà |
| 4 | `p_DienTichXayDung` | DECIMAL(18,2) | | | Diện tích xây dựng |
| 5 | `p_TongDienTichSanXayDung` | DECIMAL(18,2) | | | Tổng diện tích sàn xây dựng |
| 6 | `p_SoTang` | INT | | | Số tầng |
| 7 | `p_NamDuaVaoSuDung` | INT | | | Năm đưa vào sử dụng |
| 8 | `p_MaHinhThucSoHuu` | INT | | [`DM_HinhThucSoHuu(Ma)`](../../danh_muc/tables/DM_HinhThucSoHuu.sql) | Mã hình thức sở hữu |
| 9 | `p_DiaChi` | VARCHAR(255) | | | Địa chỉ |
| 10 | `p_MaTinhTrangSuDung` | INT | | [`DM_TrangThaiSuDungCSVC(Ma)`](../../danh_muc/tables/DM_TrangThaiSuDungCSVC.sql) | Mã tình trạng sử dụng |
| 11 | `p_NgayChuyenTrangThai` | VARCHAR(10) | | | Ngày chuyển trạng thái |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `UPDATED`, `NOT_FOUND` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi `ToaNha` |

---

## III. [FN_Update_PhongHocGiangDuongHoiTruong](../functions/update/FN_Update_PhongHocGiangDuongHoiTruong.sql)

### Mô tả

Hàm cập nhật thông tin phòng học, giảng đường, hội trường theo ID.

### Tham số

| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần cập nhật |
| 2 | `p_MaPhongHocGiangDuongHoiTruong` | VARCHAR(50) | | | Mã phòng học, giảng đường, hội trường |
| 3 | `p_TenPhongHocGiangDuongHoiTruong` | VARCHAR(255) | | | Tên phòng học, giảng đường, hội trường |
| 4 | `p_DienTich` | DECIMAL(18,2) | | | Diện tích |
| 5 | `p_MaHinhThucSuDung` | INT | | [`DM_HinhThucSuDung(Ma)`](../../danh_muc/tables/DM_HinhThucSuDung.sql) | Mã hình thức sử dụng |
| 6 | `p_NamDuaVaoSuDung` | INT | | | Năm đưa vào sử dụng |
| 7 | `p_DiaChi` | VARCHAR(255) | | | Địa chỉ |
| 8 | `p_MaTinhTrangSuDung` | INT | | [`DM_TrangThaiSuDungCSVC(Ma)`](../../danh_muc/tables/DM_TrangThaiSuDungCSVC.sql) | Mã tình trạng sử dụng |
| 9 | `p_NgayChuyenTrangThai` | VARCHAR(10) | | | Ngày chuyển trạng thái |
| 10 | `p_QuyMoChoNgoi` | INT | | | Quy mô chỗ ngồi |
| 11 | `p_MaTinhTrangCSVC` | INT | | [`DM_TinhTrangCSVC(Ma)`](../../danh_muc/tables/DM_TinhTrangCSVC.sql) | Mã tình trạng CSVC |
| 12 | `p_MaPhanLoaiCSVC` | INT | | [`DM_PhanLoaiCSVC(Ma)`](../../danh_muc/tables/DM_PhanLoaiCSVC.sql) | Mã phân loại |
| 13 | `p_MaLoaiPhongHoc` | INT | | [`DM_LoaiPhongHoc(Ma)`](../../danh_muc/tables/DM_LoaiPhongHoc.sql) | Mã loại phòng học |
| 14 | `p_MaLoaiDeAnChuongTrinh` | INT | | [`DM_LoaiDeAnChuongTrinh(Ma)`](../../danh_muc/tables/DM_LoaiDeAnChuongTrinh.sql) | Mã loại đề án |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `UPDATED`, `NOT_FOUND` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi `PhongHocGiangDuongHoiTruong` |

---

## IV. [FN_Update_KyTucXa](../functions/update/FN_Update_KyTucXa.sql)

### Mô tả

Hàm cập nhật thông tin ký túc xá theo ID.

### Tham số

| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần cập nhật |
| 2 | `p_MaKyTucXa` | VARCHAR(50) | | | Mã ký túc xá |
| 3 | `p_MaHinhThucSoHuu` | INT | | [`DM_HinhThucSoHuu(Ma)`](../../danh_muc/tables/DM_HinhThucSoHuu.sql) | Mã hình thức sở hữu |
| 4 | `p_NamDuaVaoSuDung` | INT | | | Năm đưa vào sử dụng |
| 5 | `p_DiaChi` | VARCHAR(255) | | | Địa chỉ |
| 6 | `p_MaTinhTrangSuDung` | INT | | [`DM_TrangThaiSuDungCSVC(Ma)`](../../danh_muc/tables/DM_TrangThaiSuDungCSVC.sql) | Mã tình trạng sử dụng |
| 7 | `p_NgayChuyenTrangThai` | VARCHAR(10) | | | Ngày chuyển trạng thái |
| 8 | `p_TongSoChoO` | INT | | | Tổng số chỗ ở KTX |
| 9 | `p_TongDienTich` | DECIMAL(18,2) | | | Tổng diện tích |
| 10 | `p_MaTinhTrangCSVC` | INT | | [`DM_TinhTrangCSVC(Ma)`](../../danh_muc/tables/DM_TinhTrangCSVC.sql) | Mã tình trạng CSVC |
| 11 | `p_SoPhongO` | INT | | | Số phòng ở cho sinh viên |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `UPDATED`, `NOT_FOUND` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi `KyTucXa` |

---

## V. [FN_Update_CongTrinhCoSoVatChat](../functions/update/FN_Update_CongTrinhCoSoVatChat.sql)

### Mô tả

Hàm cập nhật thông tin công trình cơ sở vật chất theo ID.

### Tham số

| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần cập nhật |
| 2 | `p_MaCongTrinh` | VARCHAR(50) | | | Mã công trình |
| 3 | `p_TenCongTrinh` | VARCHAR(255) | | | Tên công trình |
| 4 | `p_MaLoaiCongTrinhCSVC` | INT | | [`DM_LoaiCongTrinhCSVC(Ma)`](../../danh_muc/tables/DM_LoaiCongTrinhCSVC.sql) | Mã loại công trình |
| 5 | `p_MaMucDichSuDungCSVC` | INT | | [`DM_MucDichSuDungCSVC(Ma)`](../../danh_muc/tables/DM_MucDichSuDungCSVC.sql) | Mã mục đích sử dụng |
| 6 | `p_DoiTuongSuDung` | VARCHAR(255) | | | Đối tượng sử dụng |
| 7 | `p_DienTichSanXayDung` | DECIMAL(18,2) | | | Diện tích sàn xây dựng |
| 8 | `p_NamDuaVaoSuDung` | INT | | | Năm đưa vào sử dụng |
| 9 | `p_DiaChi` | VARCHAR(255) | | | Địa chỉ |
| 10 | `p_MaTinhTrangSuDung` | INT | | [`DM_TrangThaiSuDungCSVC(Ma)`](../../danh_muc/tables/DM_TrangThaiSuDungCSVC.sql) | Mã tình trạng sử dụng |
| 11 | `p_NgayChuyenTrangThai` | VARCHAR(10) | | | Ngày chuyển trạng thái |
| 12 | `p_VonBanDau` | DECIMAL(18,2) | | | Vốn ban đầu |
| 13 | `p_VonDauTu` | DECIMAL(18,2) | | | Vốn đầu tư |
| 14 | `p_MaTinhTrangCSVC` | INT | | [`DM_TinhTrangCSVC(Ma)`](../../danh_muc/tables/DM_TinhTrangCSVC.sql) | Mã tình trạng CSVC |
| 15 | `p_MaHinhThucSoHuu` | INT | | [`DM_HinhThucSoHuu(Ma)`](../../danh_muc/tables/DM_HinhThucSoHuu.sql) | Mã hình thức sở hữu |
| 16 | `p_MaLuaChon_CongTrinhTrongNha` | INT | | [`DM_LuaChon(Ma)`](../../danh_muc/tables/DM_LuaChon.sql) | Mã công trình CSVC trong nhà |
| 17 | `p_SoPhongOCongVuChoCBGD` | INT | | | Số phòng ở công vụ cho cán bộ giảng dạy |
| 18 | `p_SoChoOChoCBGD` | INT | | | Số chỗ ở cho cán bộ giảng dạy |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `UPDATED`, `NOT_FOUND` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi `CongTrinhCoSoVatChat` |

---

## VI. [FN_Update_PhongThiNghiem](../functions/update/FN_Update_PhongThiNghiem.sql)

### Mô tả

Hàm cập nhật thông tin phòng thí nghiệm theo ID.

### Tham số

| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần cập nhật |
| 2 | `p_MaCongTrinhCSVC` | VARCHAR(50) | | [`CongTrinhCoSoVatChat(MaCongTrinh)`](../tables/CongTrinhCoSoVatChat.sql) | Mã công trình CSVC |
| 3 | `p_MaLoaiPhongThiNghiem` | INT | | [`DM_LoaiPhongThiNghiem(Ma)`](../../danh_muc/tables/DM_LoaiPhongThiNghiem.sql) | Mã loại phòng thí nghiệm |
| 4 | `p_MaLinhVucDaoTao` | INT | | [`DM_LinhVucDaoTao(Ma)`](../../danh_muc/tables/DM_LinhVucDaoTao.sql) | Mã phục vụ ngành |
| 5 | `p_MucDoDapUngNhuCauNCKH` | VARCHAR(255) | | | Mức độ đáp ứng nhu cầu NCKH |
| 6 | `p_NamDuaVaoSuDung` | INT | | | Năm đưa vào sử dụng |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `UPDATED`, `NOT_FOUND` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi `PhongThiNghiem` |

---

## VII. [FN_Update_PhongXuongThucHanh](../functions/update/FN_Update_PhongXuongThucHanh.sql)

### Mô tả

Hàm cập nhật thông tin phòng/xưởng thực hành theo ID.

### Tham số

| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần cập nhật |
| 2 | `p_MaCongTrinhCSVC` | VARCHAR(50) | | [`CongTrinhCoSoVatChat(MaCongTrinh)`](../tables/CongTrinhCoSoVatChat.sql) | Mã công trình CSVC |
| 3 | `p_MaLinhVucDaoTao` | INT | | [`DM_LinhVucDaoTao(Ma)`](../../danh_muc/tables/DM_LinhVucDaoTao.sql) | Mã phục vụ ngành |
| 4 | `p_MucDoDapUngNhuCauNCKH` | VARCHAR(255) | | | Mức độ đáp ứng nhu cầu NCKH |
| 5 | `p_NamDuaVaoSuDung` | INT | | | Năm đưa vào sử dụng |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `UPDATED`, `NOT_FOUND` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi `PhongXuongThucHanh` |

---

## VIII. [FN_Update_ThietBiPhongThiNghiemThucHanh](../functions/update/FN_Update_ThietBiPhongThiNghiemThucHanh.sql)

### Mô tả

Hàm cập nhật thông tin thiết bị phòng thí nghiệm/thực hành theo ID.

### Tham số

| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần cập nhật |
| 2 | `p_MaThietBi` | VARCHAR(50) | | | Mã thiết bị |
| 3 | `p_MaCongTrinhCSVC` | VARCHAR(50) | | [`CongTrinhCoSoVatChat(MaCongTrinh)`](../tables/CongTrinhCoSoVatChat.sql) | Mã công trình CSVC |
| 4 | `p_TenThietBi` | VARCHAR(255) | | | Tên thiết bị |
| 5 | `p_SoLuongThietBiCungLoai` | INT | | | Số lượng thiết bị cùng loại |
| 6 | `p_NamDuaVaoSuDung` | INT | | | Năm đưa vào sử dụng |
| 7 | `p_MaTinhTrangSuDung` | INT | | [`DM_TrangThaiSuDungCSVC(Ma)`](../../danh_muc/tables/DM_TrangThaiSuDungCSVC.sql) | Mã tình trạng sử dụng |
| 8 | `p_NgayChuyenTrangThai` | VARCHAR(10) | | | Ngày chuyển trạng thái |
| 9 | `p_NamSanXuat` | INT | | | Năm sản xuất |
| 10 | `p_MaQuocTich` | VARCHAR(10) | | [`DM_QuocTich(Ma)`](../../danh_muc/tables/DM_QuocTich.sql) | Mã xuất xứ |
| 11 | `p_HangSanXuat` | VARCHAR(255) | | | Hãng sản xuất |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `UPDATED`, `NOT_FOUND` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi `ThietBiPhongThiNghiemThucHanh` |

---

## IX. [FN_Update_ThuVienTrungTamHocLieu](../functions/update/FN_Update_ThuVienTrungTamHocLieu.sql)

### Mô tả

Hàm cập nhật thông tin thư viện trung tâm học liệu theo ID.

### Tham số

| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần cập nhật |
| 2 | `p_MaThuvienVaTrungTamHocLieu` | VARCHAR(50) | | | Mã thư viện và trung tâm học liệu |
| 3 | `p_TenThuvienVaTrungTamHocLieu` | VARCHAR(255) | | | Tên thư viện và trung tâm học liệu |
| 4 | `p_NamDuaVaoSuDung` | INT | | | Năm đưa vào sử dụng |
| 5 | `p_DiaChi` | VARCHAR(255) | | | Địa chỉ |
| 6 | `p_MaTinhTrangSuDung` | INT | | [`DM_TrangThaiSuDungCSVC(Ma)`](../../danh_muc/tables/DM_TrangThaiSuDungCSVC.sql) | Mã tình trạng sử dụng |
| 7 | `p_NgayChuyenTrangThai` | VARCHAR(10) | | | Ngày chuyển trạng thái |
| 8 | `p_DienTich` | DECIMAL(18,2) | | | Diện tích |
| 9 | `p_DienTichPhongDoc` | DECIMAL(18,2) | | | Diện tích phòng đọc |
| 10 | `p_SoPhongDoc` | INT | | | Số phòng đọc |
| 11 | `p_SoLuongMayTinh` | INT | | | Số lượng máy tính |
| 12 | `p_SoLuongChoNgoiDocSach` | INT | | | Số lượng chỗ ngồi đọc sách |
| 13 | `p_MaTinhTrangCSVC` | INT | | [`DM_TinhTrangCSVC(Ma)`](../../danh_muc/tables/DM_TinhTrangCSVC.sql) | Mã tình trạng CSVC |
| 14 | `p_MaHinhThucSoHuu` | INT | | [`DM_HinhThucSoHuu(Ma)`](../../danh_muc/tables/DM_HinhThucSoHuu.sql) | Mã hình thức sở hữu |
| 15 | `p_SoLuongSach` | INT | | | Số lượng sách |
| 16 | `p_SoLuongTapChi` | INT | | | Số lượng tạp chí |
| 17 | `p_SoLuongSachDienTu` | INT | | | Số lượng sách điện tử |
| 18 | `p_SoLuongTapChiDienTu` | INT | | | Số lượng tạp chí điện tử |
| 19 | `p_SoLuongThuVienLienKetTrongNuoc` | INT | | | Số lượng thư viện liên kết trong nước |
| 20 | `p_SoLuongThuVienDienTuLienKetNuocNgoai` | INT | | | Số lượng thư viện điện tử liên kết nước ngoài |
| 21 | `p_SoLuongDauSach` | INT | | | Số lượng đầu sách |
| 22 | `p_SoLuongDauTapChi` | INT | | | Số lượng đầu tạp chí |
| 23 | `p_SoLuongDauSachDienTu` | INT | | | Số lượng đầu sách điện tử |
| 24 | `p_SoLuongDauTapChiDienTu` | INT | | | Số lượng đầu tạp chí điện tử |
| 25 | `p_SoDauSachDienTuCoTruyCapTrucTuyen` | INT | | | Số đầu sách điện tử có truy cập trực tuyến |
| 26 | `p_SoDauSachCoBanIn` | INT | | | Số đầu sách có bản in |
| 27 | `p_SoBanSachInCoTheMuonTrucTiep` | INT | | | Số bản sách in có thể mượn trực tiếp |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `UPDATED`, `NOT_FOUND` hoặc `ERROR\|...` |
| `ID` | INT | ID bản ghi `ThuVienTrungTamHocLieu` |

---
*Cập nhật lần cuối: 23/01/2026*
