# Tables PostgreSQL - Module Hợp tác quốc tế

Tài liệu mô tả chi tiết 10 bảng PostgreSQL trong module Hợp tác quốc tế.
Tất cả các bảng đều có khóa chính là ID (SERIAL) và các trường audit CreatedAt, UpdatedAt.

---

## Tổng quan Tables

| # | Bảng | Mô tả |
|---|------|-------|
| 1 | [ToChucHopTacQuocTe](#i-tochuchoptacquocte) | Tổ chức hợp tác quốc tế |
| 2 | [ThongTinHopTacVoiToChuc](#ii-thongtinhoptacvoitochuc) | Thông tin hợp tác với tổ chức |
| 3 | [DoanCongTac](#iii-doancongtac) | Đoàn công tác |
| 4 | [ThanhPhanDoanCongTac](#iv-thanhphandoancongtac) | Thành phần tham gia trong đoàn công tác |
| 5 | [LuuHocSinh](#v-luuhocsinh) | Lưu học sinh/sinh viên nước ngoài |
| 6 | [GiangVienDuocCuDiDaoTao](#vi-giangvienduoccudidaotao) | Giảng viên được cử đi đào tạo |
| 7 | [GiangVienDuocCuDiGiangDayNCKH](#vii-giangvienduoccudigiangdaynckh) | Giảng viên được cử đi giảng dạy, NCKH |
| 8 | [HoiThaoHoiNghi](#viii-hoithaohoinghi) | Hội thảo/Hội nghị |
| 9 | [ThoaThuanHopTacQuocTe](#ix-thoathuanhoptacquocte) | Thỏa thuận hợp tác |
| 10 | [DeAnDuAnChuongTrinh](#x-deanduanchuongtrinh) | Đề án/Dự án/Chương trình |

---

## I. [ToChucHopTacQuocTe](../tables/ToChucHopTacQuocTe.sql)

Lưu trữ thông tin về các tổ chức quốc tế.

### Cấu trúc

| Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|-----|------|-----------|------------|-------|
| **ID** | SERIAL | **PK** | | ID tự tăng |
| **MaHopTac** | VARCHAR(50) | NOT NULL, UNIQUE | | Mã tổ chức hợp tác quốc tế |
| **TenToChuc** | VARCHAR(500) | NOT NULL | | Tên tổ chức/cơ sở giáo dục quốc tế |
| **MaQuocGia** | VARCHAR(10) | NOT NULL, FK | [DM_QuocTich(Ma)](../../danh_muc/tables/DM_QuocTich.sql) | Mã quốc gia của tổ chức |
| **NoiDung** | TEXT | NULL | | Nội dung hợp tác |
| **ThoiGianKyKet** | DATE | NOT NULL | | Thời gian ký kết hợp tác |
| **KetQuaHopTac** | TEXT | NULL | | Kết quả hợp tác |
| **LoaiToChuc** | VARCHAR(200) | NULL | | Loại tổ chức |

### Chỉ mục (Indexes)

- `IX_ToChucHTQT_TenToChuc` — Chỉ mục trên tên tổ chức để tìm kiếm nhanh
- `IX_ToChucHTQT_MaQuocGia` — Chỉ mục trên mã quốc gia để lọc theo quốc gia
- `IX_ToChucHTQT_ThoiGianKyKet` — Chỉ mục trên ngày ký kết để sắp xếp thời gian

---

## II. [ThongTinHopTacVoiToChuc](../tables/ThongTinHopTacVoiToChuc.sql)

Lưu trữ thông tin hợp tác với các tổ chức.

### Cấu trúc

| Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|-----|------|-----------|------------|-------|
| **ID** | SERIAL | **PK** | | ID tự tăng |
| **MaHopTac** | VARCHAR(50) | NOT NULL, FK | [ToChucHopTacQuocTe(MaHopTac)](../tables/ToChucHopTacQuocTe.sql) | Mã tổ chức hợp tác quốc tế |
| **ThoiGianHopTacTu** | DATE | NOT NULL | | Thời gian bắt đầu hợp tác |
| **ThoiGianHopTacDen** | DATE | NULL | | Thời gian kết thúc hợp tác |
| **TenThoaThuan** | VARCHAR(500) | NULL | | Tên thỏa thuận |
| **ThongTinLienHeDoiTac** | TEXT | NULL | | Thông tin liên hệ của đối tác |
| **MucTieu** | TEXT | NULL | | Mục tiêu của hợp tác |
| **DonViTrienKhai** | VARCHAR(500) | NULL | | Đơn vị triển khai hợp tác |
| **MaHinhThucHopTac** | INT | NULL, FK | [DM_HopTac(Ma)](../../danh_muc/tables/DM_HopTac.sql) | Hình thức hợp tác |
| **SanPhamChinh** | TEXT | NULL | | Sản phẩm chính |

### Chỉ mục (Indexes)

- `IX_ThongTinHopTac_MaHopTac` — Chỉ mục trên khóa ngoại để truy vấn nhanh
- `IX_ThongTinHopTac_ThoiGian` — Chỉ mục trên ngày bắt đầu để lọc theo thời gian
- `IX_ThongTinHopTac_HinhThuc` — Chỉ mục trên hình thức hợp tác

---

## III. [DoanCongTac](../tables/DoanCongTac.sql)

Lưu trữ thông tin về các đoàn công tác.

### Cấu trúc

| Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|-----|------|-----------|------------|-------|
| **ID** | SERIAL | **PK** | | ID tự tăng |
| **MaDoanCongTac** | VARCHAR(50) | NOT NULL, UNIQUE | | Mã định danh đoàn công tác |
| **MaPhanLoaiDoanVaoRa** | INT | NOT NULL, FK | [DM_PhanLoaiDoanVaoRa(Ma)](../../danh_muc/tables/DM_PhanLoaiDoanVaoRa.sql) | Phân loại đoàn ra/đoàn vào |
| **TenDoanCongTac** | VARCHAR(500) | NOT NULL | | Tên đoàn công tác |
| **SoQuyetDinh** | VARCHAR(100) | NULL | | Số quyết định |
| **NgayQuyetDinh** | DATE | NULL | | Ngày ký quyết định |
| **MaQuocGiaDoanDuocCu** | VARCHAR(10) | NOT NULL, FK | [DM_QuocTich(Ma)](../../danh_muc/tables/DM_QuocTich.sql) | Quốc gia đoàn được cử đến |
| **ThoiGianBatDau** | DATE | NOT NULL | | Thời gian bắt đầu công tác |
| **ThoiGianKetThuc** | DATE | NULL | | Thời gian kết thúc công tác |
| **MucDichCongTac** | TEXT | NULL | | Mục đích công tác |
| **KetQuaCongTac** | TEXT | NULL | | Kết quả đạt được từ công tác |

### Chỉ mục (Indexes)

- `IX_DoanCT_Ten` — Chỉ mục trên tên đoàn để tìm kiếm
- `IX_DoanCT_PhanLoai` — Chỉ mục trên phân loại để lọc đoàn đi/đoàn đến
- `IX_DoanCT_QuocGia` — Chỉ mục trên quốc gia
- `IX_DoanCT_ThoiGian` — Chỉ mục trên ngày bắt đầu

---

## IV. [ThanhPhanDoanCongTac](../tables/ThanhPhanDoanCongTac.sql)

Lưu trữ danh sách cán bộ tham gia trong từng đoàn công tác và vai trò của họ.

### Cấu trúc

| Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|-----|------|-----------|------------|-------|
| **ID** | SERIAL | **PK** | | ID tự tăng |
| **MaDoanCongTac** | VARCHAR(50) | NOT NULL, FK | [DoanCongTac(MaDoanCongTac)](../tables/DoanCongTac.sql) | Mã đoàn công tác |
| **SoCCCD** | VARCHAR(20) | NOT NULL, FK | [CanBo(SoCCCD)](../../can_bo/tables/CanBo.sql) | CCCD của cán bộ tham gia |
| **MaVaiTroThamGia** | INT | NOT NULL, FK | [DM_VaiTroThamGiaDoanCongTac(Ma)](../../danh_muc/tables/DM_VaiTroThamGiaDoanCongTac.sql) | Vai trò tham gia |

### Chỉ mục (Indexes)

- `IX_ThanhPhanDCT_Doan` — Chỉ mục trên mã đoàn để truy vấn thành phần đoàn
- `IX_ThanhPhanDCT_CanBo` — Chỉ mục trên CCCD cán bộ
- `IX_ThanhPhanDCT_VaiTro` — Chỉ mục trên vai trò tham gia

---

## V. [LuuHocSinh](../tables/LuuHocSinh.sql)

Lưu trữ thông tin sinh viên/lưu học sinh nước ngoài.

### Cấu trúc

| Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|-----|------|-----------|------------|-------|
| **ID** | SERIAL | **PK** | | ID tự tăng |
| **SoCCCD** | VARCHAR(20) | NOT NULL, UNIQUE, FK | [NguoiHoc(SoCCCD)](../../nguoi_hoc/tables/NguoiHoc.sql) | CCCD của lưu học sinh |
| **MaNguonKinhPhi** | INT | NOT NULL, FK | [DM_NguonKinhPhiLuuHocSinh(Ma)](../../danh_muc/tables/DM_NguonKinhPhiLuuHocSinh.sql) | Nguồn kinh phí hỗ trợ |
| **MaLoaiLuuHocSinh** | INT | NOT NULL, FK | [DM_LoaiLuuHocSinh(Ma)](../../danh_muc/tables/DM_LoaiLuuHocSinh.sql) | Loại lưu học sinh (kỹ sư, thạc sĩ, v.v.) |

### Chỉ mục (Indexes)

- `IX_LuuHocSinh_NguonKinhPhi` — Chỉ mục trên nguồn kinh phí
- `IX_LuuHocSinh_Loai` — Chỉ mục trên loại lưu học sinh

---

## VI. [GiangVienDuocCuDiDaoTao](../tables/GiangVienDuocCuDiDaoTao.sql)

Lưu trữ thông tin giảng viên được cơ sở cử đi học tập, đào tạo.

### Cấu trúc

| Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|-----|------|-----------|------------|-------|
| **ID** | SERIAL | **PK** | | ID tự tăng |
| **SoCCCD** | VARCHAR(20) | NOT NULL, FK | [CanBo(SoCCCD)](../../can_bo/tables/CanBo.sql) | CCCD của giảng viên |
| **ThoiGianBatDau** | DATE | NULL | | Thời gian bắt đầu |
| **ThoiGianKetThuc** | DATE | NULL | | Thời gian kết thúc |
| **MaHinhThucThamGia** | INT | NOT NULL, FK | [DM_HinhThucThamGiaGVDuocCuDiDaoTao(Ma)](../../danh_muc/tables/DM_HinhThucThamGiaGVDuocCuDiDaoTao.sql) | Hình thức tham gia |
| **MaQuocGiaDen** | VARCHAR(10) | NULL, FK | [DM_QuocTich(Ma)](../../danh_muc/tables/DM_QuocTich.sql) | Quốc gia đến |
| **TenCoSoGiaoDucNuocNgoai** | VARCHAR(500) | NULL | | Tên cơ sở giáo dục tham gia ở nước ngoài |
| **MaTinhTrang** | INT | NOT NULL, FK | [DM_TinhTrangGiaoVienHTQT(Ma)](../../danh_muc/tables/DM_TinhTrangGiaoVienHTQT.sql) | Tình trạng |
| **MaNguonKinhPhi** | INT | NOT NULL, FK | [DM_NguonKinhPhiGiaoVienHTQT(Ma)](../../danh_muc/tables/DM_NguonKinhPhiGiaoVienHTQT.sql) | Nguồn kinh phí |

### Chỉ mục (Indexes)

- `IX_GVDaoTao_SoCCCD` — Chỉ mục trên CCCD giảng viên
- `IX_GVDaoTao_HinhThuc` — Chỉ mục trên hình thức tham gia
- `IX_GVDaoTao_QuocGia` — Chỉ mục trên quốc gia
- `IX_GVDaoTao_TinhTrang` — Chỉ mục trên tình trạng

---

## VII. [GiangVienDuocCuDiGiangDayNCKH](../tables/GiangVienDuocCuDiGiangDayNCKH.sql)

Lưu trữ thông tin giảng viên được cơ sở cử đi giảng dạy, nghiên cứu khoa học.

### Cấu trúc

| Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|-----|------|-----------|------------|-------|
| **ID** | SERIAL | **PK** | | ID tự tăng, khóa chính |
| **SoCCCD** | VARCHAR(20) | NOT NULL, FK | [CanBo(SoCCCD)](../../can_bo/tables/CanBo.sql) | CCCD của giảng viên |
| **MaHinhThucThamGia** | INT | NULL, FK | [DM_HinhThucThamGiaGVDuocCuDiDaoTao(Ma)](../../danh_muc/tables/DM_HinhThucThamGiaGVDuocCuDiDaoTao.sql) | Hình thức tham gia (giảng dạy, NCKH, v.v.) |
| **MaQuocGiaDen** | VARCHAR(10) | NOT NULL, FK | [DM_QuocTich(Ma)](../../danh_muc/tables/DM_QuocTich.sql) | Quốc gia đến |
| **TenCoSoGiaoDucNuocNgoai** | VARCHAR(500) | NOT NULL | | Tên cơ sở giáo dục tham gia ở nước ngoài |
| **ThoiGianBatDau** | DATE | NULL | | Ngày bắt đầu |
| **ThoiGianKetThuc** | DATE | NULL | | Ngày kết thúc |

### Chỉ mục (Indexes)

- `IX_GVGiangDay_SoCCCD` — Chỉ mục trên CCCD giảng viên
- `IX_GVGiangDay_HinhThuc` — Chỉ mục trên hình thức tham gia
- `IX_GVGiangDay_QuocGia` — Chỉ mục trên quốc gia

---

## VIII. [HoiThaoHoiNghi](../tables/HoiThaoHoiNghi.sql)

Lưu trữ thông tin về các hội thảo, hội nghị quốc tế tổ chức hoặc tham gia.

### Cấu trúc

| Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|-----|------|-----------|------------|-------|
| **ID** | SERIAL | **PK** | | ID tự tăng |
| **MaHoiThaoHoiNghi** | VARCHAR(50) | NOT NULL, UNIQUE | | Mã hội thảo/hội nghị |
| **TenHoiNghiHoiThao** | VARCHAR(500) | NOT NULL | | Tên hội thảo/hội nghị |
| **CoQuanCapPhep** | VARCHAR(500) | NULL | | Cơ quan cấp phép/chỉ đạo |
| **MucTieu** | TEXT | NULL | | Mục tiêu của hội thảo/hội nghị |
| **NoiDung** | TEXT | NULL | | Nội dung chính |
| **SoLuongDaiBieu** | INT | NULL | | Số lượng đại biểu tham gia (trong nước) |
| **SoLuongDaiBieuQuocTe** | INT | NULL | | Số lượng đại biểu quốc tế |
| **ThoiGianToChuc** | DATE | NULL | | Ngày tổ chức |
| **DiaDiemToChuc** | VARCHAR(500) | NULL | | Địa điểm tổ chức |
| **MaNguonKinhPhi** | INT | NULL, FK | [DM_NguonKinhPhiHTQT(Ma)](../../danh_muc/tables/DM_NguonKinhPhiHTQT.sql) | Nguồn kinh phí |
| **DonViChuTri** | VARCHAR(500) | NULL | | Đơn vị chủ trì/tổ chức |

### Chỉ mục (Indexes)

- `IX_HoiThaoHoiNghi_Ten` — Chỉ mục trên tên hội thảo
- `IX_HoiThaoHoiNghi_ThoiGian` — Chỉ mục trên ngày tổ chức
- `IX_HoiThaoHoiNghi_NguonKinhPhi` — Chỉ mục trên nguồn kinh phí

---

## IX. [ThoaThuanHopTacQuocTe](../tables/ThoaThuanHopTacQuocTe.sql)

Lưu trữ thông tin các thỏa thuận, hiệp định hợp tác quốc tế được ký kết.

### Cấu trúc

| Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|-----|------|-----------|------------|-------|
| **ID** | SERIAL | **PK** | | ID tự tăng |
| **MaThoaThuan** | VARCHAR(50) | NOT NULL, UNIQUE | | Mã thỏa thuận |
| **TenThoaThuan** | VARCHAR(500) | NOT NULL | | Tên thỏa thuận |
| **NoiDungTomTat** | TEXT | NULL | | Tóm tắt nội dung thỏa thuận |
| **TenToChucCaNhanHopTac** | VARCHAR(500) | NULL | | Tên tổ chức/cá nhân hợp tác |
| **NgayKyKet** | DATE | NOT NULL | | Ngày ký kết thỏa thuận |
| **SoVanBanKyKet** | VARCHAR(100) | NULL | | Số văn bản ký kết |
| **MaQuocGiaHopTac** | VARCHAR(10) | NULL, FK | [DM_QuocTich(Ma)](../../danh_muc/tables/DM_QuocTich.sql) | Mã quốc gia hợp tác |
| **NgayHetHan** | DATE | NULL | | Ngày hết hạn thỏa thuận |

### Chỉ mục (Indexes)

- `IX_ThoaThuan_Ten` — Chỉ mục trên tên thỏa thuận
- `IX_ThoaThuan_NgayKyKet` — Chỉ mục trên ngày ký kết
- `IX_ThoaThuan_QuocGia` — Chỉ mục trên quốc gia hợp tác

---

## X. [DeAnDuAnChuongTrinh](../tables/DeAnDuAnChuongTrinh.sql)

Lưu trữ thông tin các đề án, dự án, chương trình hợp tác quốc tế.

### Cấu trúc

| Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|-----|------|-----------|------------|-------|
| **ID** | SERIAL | **PK** | | ID tự tăng |
| **MaDeAn** | VARCHAR(50) | NOT NULL, UNIQUE | | Mã đề án/dự án/chương trình |
| **TenDeAn** | VARCHAR(500) | NOT NULL | | Tên đề án/dự án/chương trình |
| **NoiDungTomTat** | TEXT | NULL | | Tóm tắt nội dung |
| **MucTieu** | TEXT | NULL | | Mục tiêu cụ thể của dự án |
| **ThoiGianHopTacTu** | DATE | NOT NULL | | Ngày bắt đầu hợp tác |
| **ThoiGianHopTacDen** | DATE | NULL | | Ngày kết thúc hợp tác |
| **TongKinhPhi** | DECIMAL(18,2) | NULL | | Tổng kinh phí dự án |
| **MaNguonKinhPhi** | INT | NULL, FK | [DM_NguonKinhPhiDeAn(Ma)](../../danh_muc/tables/DM_NguonKinhPhiDeAn.sql) | Nguồn kinh phí |

### Chỉ mục (Indexes)

- `IX_DeAn_Ten` — Chỉ mục trên tên đề án
- `IX_DeAn_ThoiGian` — Chỉ mục trên ngày bắt đầu
- `IX_DeAn_NguonKinhPhi` — Chỉ mục trên nguồn kinh phí
