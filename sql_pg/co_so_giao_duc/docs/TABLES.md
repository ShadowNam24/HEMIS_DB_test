# Tables PostgreSQL - Module Cơ sở giáo dục

Tài liệu mô tả chi tiết 13 bảng PostgreSQL trong module Cơ sở giáo dục.

> [!NOTE]
> Tất cả các bảng đều có khóa chính là `ID` (SERIAL) và các trường audit `CreatedAt`, `UpdatedAt`.

---

## Tổng quan Tables

| # | Bảng | Sheet | Mô tả |
|---|------|-------|-------|
| 1 | [DonViLienKetDaoTao](#i-donvilienketdaotao) | DVLKDT | Đơn vị liên kết đào tạo giáo dục |
| 2 | [LichSuDoiTenTruong](#ii-lichsudoitentruong) | LSDT | Danh sách lịch sử đổi tên trường |
| 3 | [DauMoiLienHe](#iii-daumoilienhe) | DMLH | Danh sách đầu mối liên hệ |
| 4 | [ThongTinKiemDinh_CSGD](#iv-thongtinkiemdinh_csgd) | TTKD | Thông tin kiểm định |
| 5 | [CoCauToChuc](#v-cocautochuc) | CCTC | Thông tin cơ cấu tổ chức |
| 6 | [ThiDuaKhenThuong](#vi-thiduakhenthuong) | TDKT | Danh hiệu thi đua, giải thưởng, khen thưởng |
| 7 | [KhoaHoc](#vii-khoahoc) | KHOAHOC | Danh sách khóa học |
| 8 | [VanBanTuChu](#viii-vanbantuchu) | VBTC | Danh sách văn bản triển khai quyền thực hiện quyền tự chủ |
| 9 | [HoiDongTruong](#ix-hoidongtruong) | HDT | Danh sách hội đồng trường |
| 10 | [BanGiamHieu](#x-bangiamhieu) | BGH | Danh sách ban giám hiệu |
| 11 | [BanKiemSoat](#xi-bankiemsoat) | BKS | Danh sách ban kiểm soát |
| 12 | [HoiDongKhoaHocDaoTao](#xii-hoidongkhoahocdaotao) | HDKH | Danh sách hội đồng khoa học đào tạo |
| 13 | [CoDongGopVon](#xiii-codonggopvon) | CD | Danh sách cổ đông góp vốn |

---

## I. [DonViLienKetDaoTao](../tables/DonViLienKetDaoTao.sql)

Lưu trữ thông tin đơn vị liên kết đào tạo giáo dục.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | MaDonViLienKet | VARCHAR(50) | NOT NULL, UNIQUE | | Mã đơn vị liên kết |
| 3 | TenDonViLienKet | VARCHAR(500) | NOT NULL | | Tên đơn vị liên kết |
| 4 | DiaChi | VARCHAR(500) | | | Địa chỉ |
| 5 | DienThoai | VARCHAR(20) | | | Điện thoại |
| 6 | MaLoaiLienKet | VARCHAR(2) | | [`DM_LoaiLienKet(Ma)`](../../danh_muc/tables/DM_LoaiLienKet.sql) | Mã loại liên kết |

### Indexes

- `IX_DVLKDT_TenDonVi`
- `IX_DVLKDT_MaLoaiLienKet`

---

## II. [LichSuDoiTenTruong](../tables/LichSuDoiTenTruong.sql)

Lưu trữ danh sách lịch sử đổi tên trường.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | TenTruongCu | VARCHAR(500) | | | Tên trường cũ |
| 3 | TenTruongCuTiengAnh | VARCHAR(500) | | | Tên trường cũ tiếng Anh |
| 4 | SoQuyetDinhDoiTen | VARCHAR(100) | NOT NULL | | Số quyết định đổi tên |
| 5 | NgayKyQuyetDinhDoiTen | DATE | NOT NULL | | Ngày tháng năm ký quyết định đổi tên |

### Indexes

- `IX_LSDTT_TenTruongCu`
- `IX_LSDTT_NgayKyQD`

---

## III. [DauMoiLienHe](../tables/DauMoiLienHe.sql)

Lưu trữ danh sách đầu mối liên hệ.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | MaLoaiDauMoi | INT | | [`DM_MaDauMoiLienHe(Ma)`](../../danh_muc/tables/DM_MaDauMoiLienHe.sql) | Mã loại đầu mối liên hệ |
| 3 | HoTen | VARCHAR(200) | | | Họ tên |
| 4 | ChucVu | VARCHAR(200) | | | Chức vụ |
| 5 | SoDienThoai | VARCHAR(20) | | | Số điện thoại |
| 6 | Email | VARCHAR(100) | | | Email |

### Indexes

- `IX_DMLH_HoTen`
- `IX_DMLH_MaLoaiDauMoi`

---

## IV. [ThongTinKiemDinh_CSGD](../tables/ThongTinKiemDinh.sql)

Lưu trữ thông tin kiểm định cơ sở giáo dục.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | MaToChucKiemDinh | VARCHAR(50) | NOT NULL | [`DM_ToChucKiemDinh(Ma)`](../../danh_muc/tables/DM_ToChucKiemDinh.sql) | Mã tổ chức kiểm định |
| 3 | MaKetQuaKiemDinh | VARCHAR(2) | NOT NULL | [`DM_KetQuaKiemDinh(Ma)`](../../danh_muc/tables/DM_KetQuaKiemDinh.sql) | Mã kết quả kiểm định |
| 4 | SoQuyetDinhKiemDinh | VARCHAR(100) | | | Số quyết định kiểm định |
| 5 | NgayCapChungNhanKiemDinh | DATE | | | Ngày tháng năm cấp chứng nhận kiểm định |
| 6 | ThoiHanKiemDinh | DATE | | | Thời hạn kiểm định |

### Indexes

- `IX_TTKD_CSGD_MaToChucKiemDinh`
- `IX_TTKD_CSGD_MaKetQuaKiemDinh`
- `IX_TTKD_CSGD_NgayCapChungNhan`

---

## V. [CoCauToChuc](../tables/CoCauToChuc.sql)

Lưu trữ thông tin cơ cấu tổ chức phòng ban.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | MaPhongBan | VARCHAR(50) | NOT NULL, UNIQUE | | Mã phòng ban, đơn vị |
| 3 | TenPhongBan | VARCHAR(500) | NOT NULL | | Tên phòng ban, đơn vị |
| 4 | MaLoaiPhongBan | VARCHAR(50) | NOT NULL | [`DM_LoaiPhongBan(Ma)`](../../danh_muc/tables/DM_LoaiPhongBan.sql) | Mã loại phòng ban |
| 5 | MaPhongBanCha | VARCHAR(50) | | [`CoCauToChuc(MaPhongBan)`](../tables/CoCauToChuc.sql) | Mã phòng ban đơn vị cha |
| 6 | SoQuyetDinhThanhLap | VARCHAR(100) | | | Số quyết định thành lập |
| 7 | NgayRaQuyetDinh | DATE | | | Ngày ra quyết định |
| 8 | MaTrangThaiHoatDong | INT | | [`DM_TrangThaiHoatDong(Ma)`](../../danh_muc/tables/DM_TrangThaiHoatDong.sql) | Mã trạng thái hoạt động |
| 9 | MaDinhDanhDienTu | VARCHAR(100) | | | Mã định danh điện tử |

### Indexes

- `IX_CCTC_TenPhongBan`
- `IX_CCTC_MaLoaiPhongBan`
- `IX_CCTC_MaPhongBanCha`
- `IX_CCTC_MaTrangThaiHoatDong`

---

## VI. [ThiDuaKhenThuong](../tables/ThiDuaKhenThuong.sql)

Lưu trữ thông tin danh hiệu thi đua, giải thưởng, khen thưởng.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | MaLoaiDanhHieu | INT | NOT NULL | [`DM_LoaiThiDuaGiaiThuong(Ma)`](../../danh_muc/tables/DM_LoaiThiDuaGiaiThuong.sql) | Mã loại danh hiệu thi đua, giải thưởng, khen thưởng |
| 3 | DanhHieuKhenThuongID | INT | NOT NULL | [`DM_ThiDuaGiaiThuongKhenThuong(ID)`](../../danh_muc/tables/DM_ThiDuaGiaiThuongKhenThuong.sql) | Mã danh hiệu thi đua, danh hiệu vinh dự và giải thưởng nhà nước, hình thức khen thưởng |
| 4 | SoQuyetDinhKhenThuong | VARCHAR(100) | NOT NULL | | Số quyết định khen thưởng |
| 5 | MaPhuongThucKhenThuong | INT | NOT NULL | [`DM_PhuongThucKhenThuong(Ma)`](../../danh_muc/tables/DM_PhuongThucKhenThuong.sql) | Mã phương thức khen thưởng |
| 6 | NamKhenThuong | INT | NOT NULL | | Năm khen thưởng |
| 7 | MaCapKhenThuong | INT | NOT NULL | [`DM_CapKhenThuong(Ma)`](../../danh_muc/tables/DM_CapKhenThuong.sql) | Mã cấp khen thưởng |

### Indexes

- `IX_TDKT_MaLoaiDanhHieu`
- `IX_TDKT_NamKhenThuong`
- `IX_TDKT_MaPhuongThucKhenThuong`

---

## VII. [KhoaHoc](../tables/KhoaHoc.sql)

Lưu trữ danh sách khóa học.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | TuNam | INT | NOT NULL | | Từ năm |
| 3 | DenNam | INT | NOT NULL | | Đến năm |

### Indexes

- `IX_KhoaHoc_TuNam`
- `IX_KhoaHoc_DenNam`

---

## VIII. [VanBanTuChu](../tables/VanBanTuChu.sql)

Lưu trữ danh sách văn bản triển khai thực hiện quyền tự chủ.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | TenVanBan | VARCHAR(500) | NOT NULL | | Tên văn bản tự chủ |
| 3 | MaLoaiVanBan | VARCHAR(2) | NOT NULL | [`DM_LoaiVanBan(Ma)`](../../danh_muc/tables/DM_LoaiVanBan.sql) | Mã loại văn bản tự chủ |
| 4 | NoiDungVanBan | TEXT | | | Nội dung văn bản |
| 5 | QuyetDinhBanHanh | VARCHAR(100) | NOT NULL | | Quyết định ban hành |
| 6 | CoQuanBanHanhQuyetDinh | VARCHAR(500) | | | Cơ quan ban hành quyết định |
| 7 | NgayBanHanhQuyetDinh | DATE | | | Ngày ban hành quyết định |
| 8 | MaTrangThaiVanBan | INT | | [`DM_TrangThaiVanBan(Ma)`](../../danh_muc/tables/DM_TrangThaiVanBan.sql) | Mã trạng thái văn bản |
| 9 | NgayChuyenTrangThai | DATE | | | Ngày chuyển trạng thái |
| 10 | TuNam | INT | | | Từ năm |
| 11 | DenNam | INT | | | Đến năm |

### Indexes

- `IX_VBTC_TenVanBan`
- `IX_VBTC_MaLoaiVanBan`
- `IX_VBTC_MaTrangThaiVanBan`
- `IX_VBTC_NgayBanHanh`

---

## IX. [HoiDongTruong](../tables/HoiDongTruong.sql)

Lưu trữ danh sách thành viên Hội đồng trường.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | SoCCCD | VARCHAR(20) | NOT NULL | [`CanBo(SoCCCD)`](../../can_bo/tables/CanBo.sql) | Số CMND/ CCCD/ Hộ chiếu |
| 3 | MaChucDanhHoiDong | INT | NOT NULL | [`DM_ChucDanhHoiDong(Ma)`](../../danh_muc/tables/DM_ChucDanhHoiDong.sql) | Mã chức danh hội đồng |
| 4 | SoQuyetDinh | VARCHAR(100) | NOT NULL | | Số quyết định |
| 5 | NgayRaQuyetDinh | DATE | NOT NULL | | Ngày tháng năm ban hành quyết định |
| 6 | DonViKyQuyetDinh | VARCHAR(200) | NOT NULL | | Đơn vị ký ban hành quyết định |
| 7 | ThoiHanChucDanh | VARCHAR(100) | | | Thời hạn chức danh |
| 8 | MaTrangThaiLamViec | INT | NOT NULL | [`DM_TrangThaiLamViec(Ma)`](../../danh_muc/tables/DM_TrangThaiLamViec.sql) | Mã trạng thái làm việc |
| 9 | NgayChuyenTrangThai | DATE | | | Ngày chuyển trạng thái |
| 10 | FileMinhChung | TEXT | | | File minh chứng (Link, file Scan) |

### Indexes

- `IX_HDT_SoCCCD`
- `IX_HDT_MaTrangThaiLamViec`

---

## X. [BanGiamHieu](../tables/BanGiamHieu.sql)

Lưu trữ danh sách thành viên Ban giám hiệu.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | SoCCCD | VARCHAR(20) | NOT NULL | [`CanBo(SoCCCD)`](../../can_bo/tables/CanBo.sql) | Số CMND/ CCCD/ Hộ chiếu |
| 3 | MaChucVu | INT | NOT NULL | [`DM_ChucVuCoQuanCongTac(Ma)`](../../danh_muc/tables/DM_ChucVuCoQuanCongTac.sql) | Mã chức vụ |
| 4 | SoQuyetDinhThanhLap | VARCHAR(100) | NOT NULL | | Số quyết định thành lập |
| 5 | NgayRaQuyetDinh | DATE | NOT NULL | | Ngày tháng năm ban hành quyết định |
| 6 | NoiBanHanhQuyetDinh | VARCHAR(200) | | | Nơi ban hành quyết định |
| 7 | ThoiHanChucVu | VARCHAR(100) | | | Thời hạn chức vụ |
| 8 | MaTrangThaiLamViec | INT | NOT NULL | [`DM_TrangThaiLamViec(Ma)`](../../danh_muc/tables/DM_TrangThaiLamViec.sql) | Mã trạng thái làm việc |
| 9 | NgayChuyenTrangThai | DATE | | | Ngày chuyển trạng thái |

### Indexes

- `IX_BGH_SoCCCD`
- `IX_BGH_MaTrangThaiLamViec`

---

## XI. [BanKiemSoat](../tables/BanKiemSoat.sql)

Lưu trữ danh sách thành viên Ban kiểm soát.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | SoCCCD | VARCHAR(20) | NOT NULL | [`CanBo(SoCCCD)`](../../can_bo/tables/CanBo.sql) | Số CMND/ CCCD/ Hộ chiếu |
| 3 | MaChucDanhHoiDong | INT | NOT NULL | [`DM_ChucDanhHoiDong(Ma)`](../../danh_muc/tables/DM_ChucDanhHoiDong.sql) | Mã chức danh trong ban |
| 4 | SoQuyetDinh | VARCHAR(100) | NOT NULL | | Số quyết định |
| 5 | NgayRaQuyetDinh | DATE | NOT NULL | | Ngày tháng năm ban hành quyết định |
| 6 | MaTrangThaiLamViec | INT | NOT NULL | [`DM_TrangThaiLamViec(Ma)`](../../danh_muc/tables/DM_TrangThaiLamViec.sql) | Mã trạng thái làm việc |
| 7 | NgayChuyenTrangThai | DATE | | | Ngày chuyển trạng thái |

### Indexes

- `IX_BKS_SoCCCD`
- `IX_BKS_MaTrangThaiLamViec`

---

## XII. [HoiDongKhoaHocDaoTao](../tables/HoiDongKhoaHocDaoTao.sql)

Lưu trữ danh sách thành viên Hội đồng khoa học đào tạo.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | SoCCCD | VARCHAR(20) | NOT NULL | [`CanBo(SoCCCD)`](../../can_bo/tables/CanBo.sql) | Số CMND/ CCCD/ Hộ chiếu |
| 3 | MaChucDanhHoiDong | INT | NOT NULL | [`DM_ChucDanhHoiDong(Ma)`](../../danh_muc/tables/DM_ChucDanhHoiDong.sql) | Mã chức danh hội đồng |
| 4 | SoQuyetDinh | VARCHAR(100) | NOT NULL | | Số quyết định |
| 5 | NgayRaQuyetDinh | DATE | NOT NULL | | Ngày tháng năm ban hành quyết định |
| 6 | MaTrangThaiLamViec | INT | NOT NULL | [`DM_TrangThaiLamViec(Ma)`](../../danh_muc/tables/DM_TrangThaiLamViec.sql) | Mã trạng thái làm việc |
| 7 | NgayChuyenTrangThai | DATE | | | Ngày chuyển trạng thái |

### Indexes

- `IX_HDKH_SoCCCD`
- `IX_HDKH_MaTrangThaiLamViec`

---

## XIII. [CoDongGopVon](../tables/CoDongGopVon.sql)

Lưu trữ danh sách cổ đông góp vốn.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | TenCaNhanToChuc | VARCHAR(200) | NOT NULL | | Tên cá nhân, tổ chức góp vốn |
| 3 | SoCCCD | VARCHAR(20) | | | Số CMND/ CCCD/ Hộ chiếu |
| 4 | DiaChi | VARCHAR(500) | | | Địa chỉ |
| 5 | TyLeGopVon | DECIMAL(5,2) | NOT NULL | | Tỷ lệ góp vốn (%) |
| 6 | NgayGopVon | DATE | | | Ngày góp vốn |

### Indexes

- `IX_CDGV_TenCaNhanToChuc`

---
*Cập nhật lần cuối: 23/01/2026*