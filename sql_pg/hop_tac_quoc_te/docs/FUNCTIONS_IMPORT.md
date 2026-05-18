# Functions IMPORT PostgreSQL - Module Hợp tác quốc tế

Tài liệu này mô tả chi tiết tất cả các hàm Import dữ liệu trong module Hợp tác quốc tế.

## Tổng quan

| # | Hàm | Mô tả |
|---|-----|-------|
| 1 | [FN_Import_ToChucHopTacQuocTe](#i-fn_import_tochuchoptacquocte) | Thông tin tổ chức hợp tác quốc tế |
| 2 | [FN_Import_ThongTinHopTacVoiToChuc](#ii-fn_import_thongtinhoptacvoitochuc) | Thông tin hợp tác với tổ chức |
| 3 | [FN_Import_DoanCongTac](#iii-fn_import_doancongtac) | Thông tin đoàn công tác |
| 4 | [FN_Import_ThanhPhanDoanCongTac](#iv-fn_import_thanhphandoancongtac) | Thành phần tham gia đoàn công tác |
| 5 | [FN_Import_LuuHocSinh](#v-fn_import_luuhocsinh) | Thông tin lưu học sinh/sinh viên nước ngoài |
| 6 | [FN_Import_GiangVienDuocCuDiDaoTao](#vi-fn_import_giangvienduoccudidaotao) | Thông tin giảng viên được cử đi đào tạo |
| 7 | [FN_Import_GiangVienDuocCuDiGiangDayNCKH](#vii-fn_import_giangvienduoccudigiangdaynckh) | Thông tin giảng viên được cử đi giảng dạy/NCKH |
| 8 | [FN_Import_HoiThaoHoiNghi](#viii-fn_import_hoithaohoinghi) | Thông tin hội thảo/hội nghị |
| 9 | [FN_Import_ThoaThuanHopTacQuocTe](#ix-fn_import_thoathuanhoptacquocte) | Thông tin thỏa thuận hợp tác |
| 10 | [FN_Import_DeAnDuAnChuongTrinh](#x-fn_import_deanduanchuongtrinh) | Thông tin đề án/dự án/chương trình |

---

## I. [FN_Import_ToChucHopTacQuocTe](../functions/import/FN_Import_ToChucHopTacQuocTe.sql)

### Mô tả

Import thông tin tổ chức hợp tác quốc tế.

### Tham số

| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| p_MaHopTac | VARCHAR(50) | Có | | Mã tổ chức hợp tác quốc tế |
| p_TenToChuc | VARCHAR(500) | Có | | Tên tổ chức/đối tác |
| p_MaQuocGia | VARCHAR(10) | Có | [DM_QuocTich(Ma)](../../danh_muc/tables/DM_QuocTich.sql) | Mã quốc gia |
| p_ThoiGianKyKet | VARCHAR(10) | Có | | Thời gian ký kết |
| p_NoiDung | TEXT | Không | | Nội dung hợp tác |
| p_KetQuaHopTac | TEXT | Không | | Kết quả hợp tác |
| p_LoaiToChuc | VARCHAR(200) | Không | | Loại tổ chức |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| Result | VARCHAR | 'INSERTED', 'UPDATED' hoặc 'ERROR\|...' |
| ID | INT | ID bản ghi 'ToChucHopTacQuocTe' |

---

## II. [FN_Import_ThongTinHopTacVoiToChuc](../functions/import/FN_Import_ThongTinHopTacVoiToChuc.sql)

### Mô tả

Import thông tin tổ chức hợp tác quốc tế.

### Tham số

| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| p_MaHopTac | VARCHAR(50) | Có | [ToChucHopTacQuocTe(MaHopTac)](../tables/ToChucHopTacQuocTe.sql) | Mã tổ chức hợp tác quốc tế |
| p_ThoiGianHopTacTu | VARCHAR(10) | Có | | Thời gian bắt đầu |
| p_ThoiGianHopTacDen | VARCHAR(10) | Không | | Thời gian kết thúc |
| p_TenThoaThuan | VARCHAR(500) | Không | | Tên thỏa thuận hợp tác cụ thể |
| p_ThongTinLienHeDoiTac | TEXT | Không | | Thông tin liên hệ đối tác |
| p_MucTieu | TEXT | Không | | Mục tiêu hợp tác |
| p_DonViTrienKhai | VARCHAR(500) | Không | | Đơn vị triển khai |
| p_MaHinhThucHopTac | INT | Không | [DM_HopTac(Ma)](../../danh_muc/tables/DM_HopTac.sql) | Hình thức hợp tác |
| p_SanPhamChinh | TEXT | Không | | Sản phẩm chính |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| Result | VARCHAR | 'INSERTED', 'UPDATED' hoặc 'ERROR\|...' |
| ID | INT | ID bản ghi 'ToChucHopTacQuocTe' |

---

## III. [FN_Import_DoanCongTac](../functions/import/FN_Import_DoanCongTac.sql)

### Mô tả

Import thông tin đoàn công tác.

### Tham số

| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| p_MaDoanCongTac | VARCHAR(50) | Có | | Mã đoàn công tác |
| p_MaPhanLoaiDoanVaoRa | INT | Có | [DM_PhanLoaiDoanVaoRa(Ma)](../../danh_muc/tables/DM_PhanLoaiDoanVaoRa.sql) | Mã phân loại đoàn vào/ra |
| p_TenDoanCongTac | VARCHAR(500) | Có | | Tên/tiêu đề đoàn công tác |
| p_SoQuyetDinh | VARCHAR(100) | Không | | Số quyết định |
| p_NgayQuyetDinh | VARCHAR(10) | Không | | Thời gian QĐ |
| p_MaQuocGiaDoanDuocCu | VARCHAR(10) | Có | [DM_QuocTich(Ma)](../../danh_muc/tables/DM_QuocTich.sql) | Quốc gia đoàn đi/đến |
| p_ThoiGianBatDau | VARCHAR(10) | Có | | Thời gian bắt đầu |
| p_ThoiGianKetThuc | VARCHAR(10) | Không | | Thời gian kết thúc |
| p_MucDichCongTac | TEXT | Không | | Mục đích công tác |
| p_KetQuaCongTac | TEXT | Không | | Kết quả công tác |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| Result | VARCHAR | 'INSERTED', 'UPDATED', 'ERROR\|...' |
| ID | INT | ID bản ghi 'DoanCongTac' |

---

## IV. [FN_Import_ThanhPhanDoanCongTac](../functions/import/FN_Import_ThanhPhanDoanCongTac.sql)

### Mô tả

Import thông tin thành phần đoàn công tác.

### Tham số

| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| p_MaDoanCongTac | VARCHAR(50) | Có | [DoanCongTac(MaDoanCongTac)](../tables/DoanCongTac.sql) | Mã đoàn công tác |
| p_SoCCCD | VARCHAR(20) | Có | [CanBo(SoCCCD)](../../../can_bo/tables/CanBo.sql) | CCCD cán bộ |
| p_MaVaiTroThamGia | INT | Có | [DM_VaiTroThamGiaDoanCongTac(Ma)](../../danh_muc/tables/DM_VaiTroThamGiaDoanCongTac.sql) | Vai trò tham gia |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| Result | VARCHAR | 'INSERTED', 'UPDATED', 'ERROR\|...' |
| ID | INT | ID bản ghi 'ThanhPhanDoanCongTac' |

---

## V. [FN_Import_LuuHocSinh](../functions/import/FN_Import_LuuHocSinh.sql)

### Mô tả

Import thông tin lưu học sinh/học viên nước ngoài.

### Tham số

| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| p_SoCCCD | VARCHAR(20) | Có | [NguoiHoc(SoCCCD)](../../../nguoi_hoc/tables/NguoiHoc.sql) | CCCD sinh viên |
| p_MaNguonKinhPhi | INT | Có | [DM_NguonKinhPhiLuuHocSinh(Ma)](../../danh_muc/tables/DM_NguonKinhPhiLuuHocSinh.sql) | Nguồn kinh phí |
| p_MaLoaiLuuHocSinh | INT | Có | [DM_LoaiLuuHocSinh(Ma)](../../danh_muc/tables/DM_LoaiLuuHocSinh.sql) | Loại lưu học sinh |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| Result | VARCHAR | 'INSERTED', 'UPDATED', 'ERROR\|...' |
| ID | INT | ID bản ghi 'LuuHocSinh' |

---

## VI. [FN_Import_GiangVienDuocCuDiDaoTao](../functions/import/FN_Import_GiangVienDuocCuDiDaoTao.sql)

### Mô tả

Import thông tin giảng viên được cử đi đào tạo.

### Tham số

| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| p_SoCCCD | VARCHAR(20) | Có | [CanBo(SoCCCD)](../../../can_bo/tables/CanBo.sql) | CCCD giảng viên |
| p_MaHinhThucThamGia | INT | Có | [DM_HinhThucThamGiaGVDuocCuDiDaoTao(Ma)](../../danh_muc/tables/DM_HinhThucThamGiaGVDuocCuDiDaoTao.sql) | Hình thức tham gia |
| p_MaQuocGiaDen | VARCHAR(10) | Không | [DM_QuocTich(Ma)](../../danh_muc/tables/DM_QuocTich.sql) | Quốc gia đến |
| p_TenCoSoGiaoDucNuocNgoai | VARCHAR(500) | Không | | Tên cơ sở giáo dục ở nước ngoài |
| p_ThoiGianBatDau | VARCHAR(10) | Không | | Thời gian bắt đầu |
| p_ThoiGianKetThuc | VARCHAR(10) | Không | | Thời gian kết thúc |
| p_MaTinhTrang | INT | Có | [DM_TinhTrangGiaoVienHTQT](../../danh_muc/tables/) | Tình trạng |
| p_MaNguonKinhPhi | INT | Có | [DM_NguonKinhPhiGiaoVienHTQT](../../danh_muc/tables/) | Nguồn kinh phí |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| Result | VARCHAR | 'INSERTED', 'UPDATED', 'ERROR\|...' |
| ID | INT | ID bản ghi 'GiangVienDuocCuDiDaoTao' |

---

## VII. [FN_Import_GiangVienDuocCuDiGiangDayNCKH](../functions/import/FN_Import_GiangVienDuocCuDiGiangDayNCKH.sql)

### Mô tả

Import thông tin giảng viên được cử đi giảng dạy nghiên cứu khoa học.

### Tham số

| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| p_SoCCCD | VARCHAR(20) | Có | [CanBo(SoCCCD)](../../../can_bo/tables/CanBo.sql) | CCCD giảng viên |
| p_MaHinhThucThamGia | INT | Không | [DM_HinhThucThamGiaGVDuocCuDiDaoTao(Ma)](../../danh_muc/tables/DM_HinhThucThamGiaGVDuocCuDiDaoTao.sql) | Hình thức |
| p_MaQuocGiaDen | VARCHAR(10) | Có | [DM_QuocTich(Ma)](../../danh_muc/tables/DM_QuocTich.sql) | Quốc gia đến |
| p_TenCoSoGiaoDucNuocNgoai | VARCHAR(500) | Có | | Tên cơ sở giáo dục ở nước ngoài |
| p_ThoiGianBatDau | VARCHAR(10) | Không | | Thời gian bắt đầu |
| p_ThoiGianKetThuc | VARCHAR(10) | Không | | Thời gian kết thúc |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| Result | VARCHAR | 'INSERTED', 'UPDATED', 'ERROR\|...' |
| ID | INT | ID bản ghi 'GiangVienDuocCuDiGiangDayNCKH' |

---

## VIII. [FN_Import_HoiThaoHoiNghi](../functions/import/FN_Import_HoiThaoHoiNghi.sql)

### Mô tả

Import thông tin hội thảo/hội nghị hợp tác quốc tế.

### Tham số

| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| p_MaHoiThaoHoiNghi | VARCHAR(50) | Có | | Mã hội thảo/hội nghị|
| p_TenHoiNghiHoiThao | VARCHAR(500) | Có | | Tên hội thảo/hội nghị |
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
| Result | VARCHAR | 'INSERTED', 'UPDATED', 'ERROR\|...' |
| ID | INT | ID bản ghi 'HoiThaoHoiNghi' |

---

## IX. [FN_Import_ThoaThuanHopTacQuocTe](../functions/import/FN_Import_ThoaThuanHopTacQuocTe.sql)

### Mô tả

Import thông tin thỏa thuận hợp tác quốc tế.

### Tham số

| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| p_MaThoaThuan | VARCHAR(50) | Có | | Mã thỏa thuận |
| p_TenThoaThuan | VARCHAR(500) | Có | | Tên thỏa thuận |
| p_NoiDungTomTat | TEXT | Không | | Tóm tắt nội dung |
| p_TenToChucCaNhanHopTac | VARCHAR(500) | Không | | Tên tổ chức/cá nhân |
| p_NgayKyKet | VARCHAR(10) | Có | | Thời gian ký |
| p_SoVanBanKyKet | VARCHAR(100) | Không | | Số VB ký |
| p_MaQuocGiaHopTac | VARCHAR(10) | Không | [DM_QuocTich(Ma)](../../danh_muc/tables/DM_QuocTich.sql) | Quốc gia |
| p_NgayHetHan | VARCHAR(10) | Không | | Thời gian hết hạn |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| Result | VARCHAR | 'INSERTED', 'UPDATED', 'ERROR\|...' |
| ID | INT | ID bản ghi 'ThoaThuanHopTacQuocTe' |

---

## X. [FN_Import_DeAnDuAnChuongTrinh](../functions/import/FN_Import_DeAnDuAnChuongTrinh.sql)

### Mô tả

Import thông tin đề án/dự án/chương trình hợp tác quốc tế.

### Tham số

| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| p_MaDeAn | VARCHAR(50) | Có | | Mã đề án/dự án/chương trình |
| p_TenDeAn | VARCHAR(500) | Có | | Tên đề án/dự án/chương trình |
| p_NoiDungTomTat | TEXT | Không | | Tóm tắt nội dung |
| p_MucTieu | TEXT | Không | | Mục tiêu |
| p_ThoiGianHopTacTu | VARCHAR(10) | Có | | Thời gian bắt đầu |
| p_ThoiGianHopTacDen | VARCHAR(10) | Không | | Thời gian kết thúc |
| p_TongKinhPhi | DECIMAL | Không | | Tổng kinh phí |
| p_MaNguonKinhPhi | INT | Không | [DM_NguonKinhPhiDeAn(Ma)](../../danh_muc/tables/DM_NguonKinhPhiDeAn.sql) | Nguồn kinh phí |

### Kết quả trả về

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| Result | VARCHAR | 'INSERTED', 'UPDATED', 'ERROR\|...' |
| ID | INT | ID bản ghi 'DeAnDuAnChuongTrinh' |
