# Functions UPDATE PostgreSQL - Module Hợp tác quốc tế

Tài liệu chi tiết về các hàm Update dữ liệu cho module Hợp tác quốc tế. Các hàm Update thường yêu cầu ID của bản ghi cần cập nhật và các tham số tùy chọn tương ứng với các trường dữ liệu. Nếu tham số được truyền vào là NULL (hoặc rỗng đối với chuỗi), giá trị cũ trong cơ sở dữ liệu sẽ được giữ nguyên (không thay đổi).

## Tổng quan

| # | Hàm | Mô tả |
|---|-----|-------|
| 1 | [FN_Update_ToChucHopTacQuocTe](#i-fn_update_tochuchoptacquocte) | Cập nhật tổ chức hợp tác quốc tế |
| 2 | [FN_Update_ThongTinHopTacVoiToChuc](#ii-fn_update_thongtinhoptacvoitochuc) | Cập nhật thông tin hợp tác với tổ chức |
| 3 | [FN_Update_DoanCongTac](#iii-fn_update_doancongtac) | Cập nhật đoàn công tác |
| 4 | [FN_Update_ThanhPhanDoanCongTac](#iv-fn_update_thanhphandoancongtac) | Cập nhật thành phần đoàn công tác |
| 5 | [FN_Update_LuuHocSinh](#v-fn_update_luuhocsinh) | Cập nhật lưu học sinh/sinh viên nước ngoài |
| 6 | [FN_Update_GiangVienDuocCuDiDaoTao](#vi-fn_update_giangvienduoccudidaotao) | Cập nhật giảng viên được cử đi đào tạo |
| 7 | [FN_Update_GiangVienDuocCuDiGiangDayNCKH](#vii-fn_update_giangvienduoccudigiangdaynckh) | Cập nhật giảng viên được cử đi giảng dạy/NCKH |
| 8 | [FN_Update_HoiThaoHoiNghi](#viii-fn_update_hoithaohoinghi) | Cập nhật hội thảo/hội nghị |
| 9 | [FN_Update_ThoaThuanHopTacQuocTe](#ix-fn_update_thoathuanhoptacquocte) | Cập nhật thỏa thuận hợp tác |
| 10 | [FN_Update_DeAnDuAnChuongTrinh](#x-fn_update_deanduanchuongtrinh) | Cập nhật đề án/dự án/chương trình |

---

## I. [FN_Update_ToChucHopTacQuocTe](../functions/update/FN_Update_ToChucHopTacQuocTe.sql)

### Mô tả

Cập nhật thông tin tổ chức hợp tác quốc tế theo ID.

### Tham số

| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| p_ID | INT | Có | | ID bản ghi Tổ chức hợp tác quốc tế |
| p_MaHopTac | VARCHAR(50) | Không | | Mã hợp tác |
| p_TenToChuc | VARCHAR(500) | Không | | Tên tổ chức |
| p_MaQuocGia | VARCHAR(10) | Không | [DM_QuocTich(Ma)](../../danh_muc/tables/DM_QuocTich.sql) | Mã quốc gia |
| p_NoiDung | TEXT | Không | | Nội dung hợp tác |
| p_ThoiGianKyKet | VARCHAR(10) | Không | | Thời gian ký kết |
| p_KetQuaHopTac | TEXT | Không | | Kết quả hợp tác |
| p_LoaiToChuc | VARCHAR(200) | Không | | Loại tổ chức |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| Result | VARCHAR | 'UPDATED', 'ERROR\|...' |
| ID | INT | ID bản ghi 'ToChucHopTacQuocTe' |

---

## II. [FN_Update_ThongTinHopTacVoiToChuc](../functions/update/FN_Update_ThongTinHopTacVoiToChuc.sql)

### Mô tả

Cập nhật thông tin hợp tác chi tiết với tổ chức theo ID.

### Tham số

| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| p_ID | INT | Có | | ID bản ghi Thông tin hợp tác với tổ chức |
| p_MaHopTac | VARCHAR(50) | Không | [ToChucHopTacQuocTe(MaHopTac)](../tables/ToChucHopTacQuocTe.sql) | Mã hợp tác |
| p_ThoiGianHopTacTu | VARCHAR(10) | Không | | Thời gian bắt đầu |
| p_ThoiGianHopTacDen | VARCHAR(10) | Không | | Thời gian kết thúc |
| p_TenThoaThuan | VARCHAR(500) | Không | | Tên thỏa thuận |
| p_ThongTinLienHeDoiTac | TEXT | Không | | Thông tin liên hệ |
| p_MucTieu | TEXT | Không | | Mục tiêu |
| p_DonViTrienKhai | VARCHAR(500) | Không | | Đơn vị triển khai |
| p_MaHinhThucHopTac | INT | Không | [DM_HopTac(Ma)](../../danh_muc/tables/DM_HopTac.sql) | Hình thức hợp tác |
| p_SanPhamChinh | TEXT | Không | | Sản phẩm chính |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| Result | VARCHAR | 'UPDATED', 'ERROR\|...' |
| ID | INT | ID bản ghi 'ThongTinHopTacVoiToChuc' |

---

## III. [FN_Update_DoanCongTac](../functions/update/FN_Update_DoanCongTac.sql)

### Mô tả

Cập nhật thông tin đoàn công tác theo ID.

### Tham số

| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| p_ID | INT | Có | | ID bản ghi Đoàn công tác |
| p_MaDoanCongTac | VARCHAR(50) | Không | | Mã đoàn |
| p_MaPhanLoaiDoanVaoRa | INT | Không | [DM_PhanLoaiDoanVaoRa(Ma)](../../danh_muc/tables/DM_PhanLoaiDoanVaoRa.sql) | Phân loại |
| p_TenDoanCongTac | VARCHAR(500) | Không | | Tên đoàn |
| p_SoQuyetDinh | VARCHAR(100) | Không | | Số quyết định |
| p_NgayQuyetDinh | VARCHAR(10) | Không | | Thời gian QĐ |
| p_MaQuocGiaDoanDuocCu | VARCHAR(10) | Không | [DM_QuocTich(Ma)](../../danh_muc/tables/DM_QuocTich.sql) | Quốc gia |
| p_ThoiGianBatDau | VARCHAR(10) | Không | | Thời gian bắt đầu |
| p_ThoiGianKetThuc | VARCHAR(10) | Không | | Thời gian kết thúc |
| p_MucDichCongTac | TEXT | Không | | Mục đích |
| p_KetQuaCongTac | TEXT | Không | | Kết quả |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| Result | VARCHAR | 'UPDATED', 'ERROR\|...' |
| ID | INT | ID bản ghi 'DoanCongTac' |

---

## IV. [FN_Update_ThanhPhanDoanCongTac](../functions/update/FN_Update_ThanhPhanDoanCongTac.sql)

### Mô tả

Cập nhật thành phần tham gia đoàn công tác theo ID.

### Tham số

| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| p_ID | INT | Có | | ID bản ghi Thành phần đoàn công tác |
| p_MaDoanCongTac | VARCHAR(50) | Không | [DoanCongTac(MaDoanCongTac)](../tables/DoanCongTac.sql) | Mã đoàn công tác |
| p_SoCCCD | VARCHAR(20) | Không | [CanBo(SoCCCD)](../../../can_bo/tables/CanBo.sql) | CCCD cán bộ |
| p_MaVaiTroThamGia | INT | Không | [DM_VaiTroThamGiaDoanCongTac(Ma)](../../danh_muc/tables/DM_VaiTroThamGiaDoanCongTac.sql) | Vai trò |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| Result | VARCHAR | 'UPDATED', 'ERROR\|...' |
| ID | INT | ID bản ghi 'ThanhPhanDoanCongTac' |

---

## V. [FN_Update_LuuHocSinh](../functions/update/FN_Update_LuuHocSinh.sql)

### Mô tả

Cập nhật thông tin lưu học sinh theo ID.

### Tham số

| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| p_ID | INT | Có | | ID bản ghi Lưu học sinh |
| p_SoCCCD | VARCHAR(20) | Không | [NguoiHoc(SoCCCD)](../../../nguoi_hoc/tables/NguoiHoc.sql) | CCCD sinh viên |
| p_MaNguonKinhPhi | INT | Không | [DM_NguonKinhPhiLuuHocSinh(Ma)](../../danh_muc/tables/DM_NguonKinhPhiLuuHocSinh.sql) | Nguồn kinh phí |
| p_MaLoaiLuuHocSinh | INT | Không | [DM_LoaiLuuHocSinh(Ma)](../../danh_muc/tables/DM_LoaiLuuHocSinh.sql) | Loại |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| Result | VARCHAR | 'UPDATED', 'ERROR\|...' |
| ID | INT | ID bản ghi 'LuuHocSinh' |

---

## VI. [FN_Update_GiangVienDuocCuDiDaoTao](../functions/update/FN_Update_GiangVienDuocCuDiDaoTao.sql)

### Mô tả

Cập nhật thông tin giảng viên đi đào tạo theo ID.

### Tham số

| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| p_ID | INT | Có | | ID bản ghi Giảng viên được cử đi đào tạo |
| p_SoCCCD | VARCHAR(20) | Không | [CanBo(SoCCCD)](../../../can_bo/tables/CanBo.sql) | CCCD giảng viên |
| p_ThoiGianBatDau | VARCHAR(10) | Không | | Thời gian bắt đầu |
| p_ThoiGianKetThuc | VARCHAR(10) | Không | | Thời gian kết thúc |
| p_MaHinhThucThamGia | INT | Không | [DM_HinhThucThamGiaGVDuocCuDiDaoTao(Ma)](../../danh_muc/tables/DM_HinhThucThamGiaGVDuocCuDiDaoTao.sql) | Hình thức |
| p_MaQuocGiaDen | VARCHAR(10) | Không | [DM_QuocTich(Ma)](../../danh_muc/tables/DM_QuocTich.sql) | Quốc gia đến |
| p_TenCoSoGiaoDucNuocNgoai | VARCHAR(500) | Không | | Tên cơ sở giáo dục ở nước ngoài |
| p_MaTinhTrang | INT | Không | [DM_TinhTrangGiaoVienHTQT(Ma)](../../danh_muc/tables/DM_TinhTrangGiaoVienHTQT.sql) | Tình trạng |
| p_MaNguonKinhPhi | INT | Không | [DM_NguonKinhPhiGiaoVienHTQT(Ma)](../../danh_muc/tables/DM_NguonKinhPhiGiaoVienHTQT.sql) | Nguồn kinh phí |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| Result | VARCHAR | 'UPDATED', 'ERROR\|...' |
| ID | INT | ID bản ghi 'GiangVienDuocCuDiDaoTao' |

---

## VII. [FN_Update_GiangVienDuocCuDiGiangDayNCKH](../functions/update/FN_Update_GiangVienDuocCuDiGiangDayNCKH.sql)

### Mô tả

Cập nhật thông tin giảng viên đi giảng dạy/NCKH theo ID.

### Tham số

| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| p_ID | INT | Có | | ID bản ghi Giảng viên được cử đi giảng dạy/NCKH |
| p_SoCCCD | VARCHAR(20) | Không | [CanBo(SoCCCD)](../../../can_bo/tables/CanBo.sql) | CCCD giảng viên |
| p_MaHinhThucThamGia | INT | Không | [DM_HinhThucThamGiaGVDuocCuDiDaoTao(Ma)](../../danh_muc/tables/DM_HinhThucThamGiaGVDuocCuDiDaoTao.sql) | Hình thức |
| p_MaQuocGiaDen | VARCHAR(10) | Không | [DM_QuocTich(Ma)](../../danh_muc/tables/DM_QuocTich.sql) | Quốc gia đến |
| p_TenCoSoGiaoDucNuocNgoai | VARCHAR(500) | Không | | Tên cơ sở giáo dục ở nước ngoài |
| p_ThoiGianBatDau | VARCHAR(10) | Không | | Thời gian bắt đầu |
| p_ThoiGianKetThuc | VARCHAR(10) | Không | | Thời gian kết thúc |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| Result | VARCHAR | 'UPDATED', 'ERROR\|...' |
| ID | INT | ID bản ghi 'GiangVienDuocCuDiGiangDayNCKH' |

---

## VIII. [FN_Update_HoiThaoHoiNghi](../functions/update/FN_Update_HoiThaoHoiNghi.sql)

### Mô tả

Cập nhật thông tin hội thảo/hội nghị theo ID.

### Tham số

| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| p_ID | INT | Có | | ID bản ghi Hội thảo/hội nghị |
| p_MaHoiThaoHoiNghi | VARCHAR(50) | Không | | Mã hội thảo |
| p_TenHoiNghiHoiThao | VARCHAR(500) | Không | | Tên hội thảo |
| p_CoQuanCapPhep | VARCHAR(500) | Không | | Cơ quan cấp phép |
| p_MucTieu | TEXT | Không | | Mục tiêu |
| p_NoiDung | TEXT | Không | | Nội dung |
| p_SoLuongDaiBieu | INT | Không | | Số đại biểu |
| p_SoLuongDaiBieuQuocTe | INT | Không | | Số đại biểu quốc tế |
| p_ThoiGianToChuc | VARCHAR(10) | Không | | Thời gian tổ chức |
| p_DiaDiemToChuc | VARCHAR(500) | Không | | Địa điểm |
| p_MaNguonKinhPhi | INT | Không | [DM_NguonKinhPhiHTQT(Ma)](../../danh_muc/tables/DM_NguonKinhPhiHTQT.sql) | Nguồn kinh phí |
| p_DonViChuTri | VARCHAR(500) | Không | | Đơn vị chủ trì |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| Result | VARCHAR | 'UPDATED', 'ERROR\|...' |
| ID | INT | ID bản ghi 'HoiThaoHoiNghi' |

---

## IX. [FN_Update_ThoaThuanHopTacQuocTe](../functions/update/FN_Update_ThoaThuanHopTacQuocTe.sql)

### Mô tả

Cập nhật thông tin thỏa thuận hợp tác theo ID.

### Tham số

| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| p_ID | INT | Có | | ID bản ghi Thỏa thuận hợp tác quốc tế |
| p_MaThoaThuan | VARCHAR(50) | Không | | Mã thỏa thuận |
| p_TenThoaThuan | VARCHAR(500) | Không | | Tên thỏa thuận |
| p_NoiDungTomTat | TEXT | Không | | Tóm tắt nội dung |
| p_TenToChucCaNhanHopTac | VARCHAR(500) | Không | | Tên tổ chức/cá nhân |
| p_NgayKyKet | VARCHAR(10) | Không | | Thời gian ký |
| p_SoVanBanKyKet | VARCHAR(100) | Không | | Số văn bản |
| p_MaQuocGiaHopTac | VARCHAR(10) | Không | [DM_QuocTich(Ma)](../../danh_muc/tables/DM_QuocTich.sql) | Quốc gia |
| p_NgayHetHan | VARCHAR(10) | Không | | Thời gian hết hạn |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| Result | VARCHAR | 'UPDATED', 'ERROR\|...' |
| ID | INT | ID bản ghi 'ThoaThuanHopTacQuocTe' |

---

## X. [FN_Update_DeAnDuAnChuongTrinh](../functions/update/FN_Update_DeAnDuAnChuongTrinh.sql)

### Mô tả

Cập nhật thông tin đề án/dự án/chương trình theo ID.

### Tham số

| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| p_ID | INT | Có | | ID bản ghi Đề án/Dự án/Chương trình |
| p_MaDeAn | VARCHAR(50) | Không | | Mã đề án/dự án/chương trình |
| p_TenDeAn | VARCHAR(500) | Không | | Tên đề án/dự án/chương trình |
| p_NoiDungTomTat | TEXT | Không | | Tóm tắt nội dung |
| p_MucTieu | TEXT | Không | | Mục tiêu |
| p_ThoiGianHopTacTu | VARCHAR(10) | Không | | Thời gian bắt đầu |
| p_ThoiGianHopTacDen | VARCHAR(10) | Không | | Thời gian kết thúc |
| p_TongKinhPhi | DECIMAL | Không | | Tổng kinh phí |
| p_MaNguonKinhPhi | INT | Không | [DM_NguonKinhPhiDeAn(Ma)](../../danh_muc/tables/DM_NguonKinhPhiDeAn.sql) | Nguồn kinh phí |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| Result | VARCHAR | 'UPDATED', 'ERROR\|...' |
| ID | INT | ID bản ghi 'DeAnDuAnChuongTrinh' |
