# Functions Import PostgreSQL - Module Cơ sở giáo dục

Tài liệu chi tiết về các hàm Import dữ liệu cho module Cơ sở giáo dục.

## Tổng quan

| # | Function | Sheet | Mô tả |
|---|----------|-------|-------|
| 1 | [FN_Import_DonViLienKetDaoTao](#i-fn_import_donvilienketdaotao) | DVLKDT | Import thông tin Đơn vị liên kết đào tạo |
| 2 | [FN_Import_LichSuDoiTenTruong](#ii-fn_import_lichsudoitentruong) | LSDT | Import thông tin Lịch sử đổi tên trường |
| 3 | [FN_Import_DauMoiLienHe](#iii-fn_import_daumoilienhe) | DMLH | Import thông tin Đầu mối liên hệ |
| 4 | [FN_Import_ThongTinKiemDinh_CSGD](#iv-fn_import_thongtinkiemdinh_csgd) | TTKD | Import thông tin kiểm định cơ sở giáo dục |
| 5 | [FN_Import_CoCauToChuc](#v-fn_import_cocautochuc) | CCTC | Import thông tin Cơ cấu tổ chức |
| 6 | [FN_Import_ThiDuaKhenThuong](#vi-fn_import_thiduakhenthuong) | TDKT | Import thông tin Thi đua khen thưởng |
| 7 | [FN_Import_KhoaHoc](#vii-fn_import_khoahoc) | KHOAHOC | Import thông tin Khóa học |
| 8 | [FN_Import_VanBanTuChu](#viii-fn_import_vanbantuchu) | VBTC | Import thông tin Văn bản tự chủ |
| 9 | [FN_Import_HoiDongTruong](#ix-fn_import_hoidongtruong) | HDT | Import thông tin Hội đồng trường |
| 10 | [FN_Import_BanGiamHieu](#x-fn_import_bangiamhieu) | BGH | Import thông tin Ban giám hiệu |
| 11 | [FN_Import_BanKiemSoat](#xi-fn_import_bankiemsoat) | BKS | Import thông tin Ban kiểm soát |
| 12 | [FN_Import_HoiDongKhoaHocDaoTao](#xii-fn_import_hoidongkhoahocdaotao) | HDKH | Import thông tin Hội đồng khoa học đào tạo |
| 13 | [FN_Import_CoDongGopVon](#xiii-fn_import_codonggopvon) | CD | Import thông tin Cổ đông góp vốn |

---

## I. [FN_Import_DonViLienKetDaoTao](../functions/import/FN_Import_DonViLienKetDaoTao.sql)

### Mô tả
Import thông tin đơn vị liên kết đào tạo giáo dục. Hàm thực hiện kiểm tra trùng lặp theo mã đơn vị liên kết. Nếu đã tồn tại sẽ cập nhật (Update), nếu chưa sẽ thêm mới (Insert).

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_MaDonViLienKet` | VARCHAR(50) | Có | | Mã đơn vị liên kết |
| 2 | `p_TenDonViLienKet` | VARCHAR(500) | Có | | Tên đơn vị liên kết |
| 3 | `p_DiaChi` | VARCHAR(500) | Không | | Địa chỉ |
| 4 | `p_DienThoai` | VARCHAR(20) | Không | | Điện thoại |
| 5 | `p_MaLoaiLienKet` | VARCHAR(2) | Không | [`DM_LoaiLienKet(Ma)`](../../danh_muc/tables/DM_LoaiLienKet.sql) | Mã loại liên kết |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | Trạng thái: `INSERTED`, `UPDATED` hoặc lỗi bắt đầu bằng `ERROR\|...` |
| 2 | `ID` | INT | ID của bản ghi trong bảng `DonViLienKetDaoTao` (nếu thành công) |

---

## II. [FN_Import_LichSuDoiTenTruong](../functions/import/FN_Import_LichSuDoiTenTruong.sql)

### Mô tả
Import thông tin lịch sử đổi tên trường. Hàm thực hiện kiểm tra trùng lặp theo số quyết định đổi tên. Nếu đã tồn tại sẽ cập nhật (Update), nếu chưa sẽ thêm mới (Insert).

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_SoQuyetDinhDoiTen` | VARCHAR(100) | Có | | Số quyết định đổi tên |
| 2 | `p_NgayKyQuyetDinhDoiTen` | VARCHAR(10) | Có | | Ngày tháng năm ký quyết định đổi tên |
| 3 | `p_TenTruongCu` | VARCHAR(500) | Không | | Tên trường cũ |
| 4 | `p_TenTruongCuTiengAnh` | VARCHAR(500) | Không | | Tên trường cũ tiếng Anh |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | Trạng thái: `INSERTED`, `UPDATED` hoặc lỗi bắt đầu bằng `ERROR\|...` |
| 2 | `ID` | INT | ID của bản ghi trong bảng `LichSuDoiTenTruong` (nếu thành công) |

---

## III. [FN_Import_DauMoiLienHe](../functions/import/FN_Import_DauMoiLienHe.sql)

### Mô tả
Import thông tin đầu mối liên hệ. Hàm luôn thực hiện thêm mới (Insert) dữ liệu, cho phép trùng Email.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_Email` | VARCHAR(100) | Có | | Email |
| 2 | `p_MaLoaiDauMoi` | INT | Không | [`DM_MaDauMoiLienHe(Ma)`](../../danh_muc/tables/DM_MaDauMoiLienHe.sql) | Mã loại đầu mối liên hệ |
| 3 | `p_HoTen` | VARCHAR(200) | Không | | Họ tên |
| 4 | `p_ChucVu` | VARCHAR(200) | Không | | Chức vụ |
| 5 | `p_SoDienThoai` | VARCHAR(20) | Không | | Số điện thoại |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | Trạng thái: `INSERTED` hoặc lỗi bắt đầu bằng `ERROR\|...` |
| 2 | `ID` | INT | ID của bản ghi trong bảng `DauMoiLienHe` (nếu thành công) |

---

## IV. [FN_Import_ThongTinKiemDinh_CSGD](../functions/import/FN_Import_ThongTinKiemDinh_CSGD.sql)

### Mô tả
Import thông tin kiểm định cơ sở giáo dục. Yêu cầu tổ chức kiểm định và kết quả kiểm định phải tồn tại trong hệ thống.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_MaToChucKiemDinh` | VARCHAR(50) | Có | [`DM_ToChucKiemDinh(Ma)`](../../danh_muc/tables/DM_ToChucKiemDinh.sql) | Mã tổ chức kiểm định |
| 2 | `p_MaKetQuaKiemDinh` | VARCHAR(2) | Có | [`DM_KetQuaKiemDinh(Ma)`](../../danh_muc/tables/DM_KetQuaKiemDinh.sql) | Mã kết quả kiểm định |
| 3 | `p_SoQuyetDinhKiemDinh` | VARCHAR(100) | Không | | Số quyết định kiểm định |
| 4 | `p_NgayCapChungNhanKiemDinh` | VARCHAR(10) | Không | | Ngày tháng năm cấp chứng nhận kiểm định |
| 5 | `p_ThoiHanKiemDinh` | VARCHAR(10) | Không | | Thời hạn kiểm định |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | Trạng thái: `INSERTED`, `UPDATED` hoặc lỗi bắt đầu bằng `ERROR\|...` |
| 2 | `ID` | INT | ID của bản ghi trong bảng `ThongTinKiemDinh_CSGD` (nếu thành công) |

---

## V. [FN_Import_CoCauToChuc](../functions/import/FN_Import_CoCauToChuc.sql)

### Mô tả
Import thông tin cơ cấu tổ chức phòng ban. Hàm thực hiện kiểm tra trùng lặp theo mã phòng ban. Nếu đã tồn tại sẽ cập nhật (Update), nếu chưa sẽ thêm mới (Insert). Đồng thời validate các mã danh mục.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_MaPhongBan` | VARCHAR(50) | Có | | Mã phòng ban, đơn vị |
| 2 | `p_TenPhongBan` | VARCHAR(500) | Có | | Tên phòng ban, đơn vị |
| 3 | `p_MaLoaiPhongBan` | VARCHAR(50) | Có | [`DM_LoaiPhongBan(Ma)`](../../danh_muc/tables/DM_LoaiPhongBan.sql) | Mã loại phòng ban |
| 4 | `p_MaPhongBanCha` | VARCHAR(50) | Không | [`CoCauToChuc(MaPhongBan)`](../tables/CoCauToChuc.sql) | Mã phòng ban đơn vị cha |
| 5 | `p_SoQuyetDinhThanhLap` | VARCHAR(100) | Không | | Số quyết định thành lập |
| 6 | `p_NgayRaQuyetDinh` | VARCHAR(10) | Không | | Ngày ra quyết định |
| 7 | `p_MaTrangThaiHoatDong` | INT | Không | [`DM_TrangThaiHoatDong(Ma)`](../../danh_muc/tables/DM_TrangThaiHoatDong.sql) | Mã trạng thái hoạt động |
| 8 | `p_MaDinhDanhDienTu` | VARCHAR(100) | Không | | Mã định danh điện tử |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | Trạng thái: `INSERTED`, `UPDATED` hoặc lỗi bắt đầu bằng `ERROR\|...` |
| 2 | `ID` | INT | ID của bản ghi trong bảng `CoCauToChuc` (nếu thành công) |

---

## VI. [FN_Import_ThiDuaKhenThuong](../functions/import/FN_Import_ThiDuaKhenThuong.sql)

### Mô tả
Import thông tin danh hiệu thi đua, giải thưởng, khen thưởng. Yêu cầu các mã danh mục phải tồn tại trong hệ thống.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_MaLoaiDanhHieu` | INT | Có | [`DM_LoaiThiDuaGiaiThuong(Ma)`](../../danh_muc/tables/DM_LoaiThiDuaGiaiThuong.sql) | Mã loại danh hiệu thi đua, giải thưởng, khen thưởng |
| 2 | `p_DanhHieuKhenThuongID` | INT | Có | [`DM_ThiDuaGiaiThuongKhenThuong(ID)`](../../danh_muc/tables/DM_ThiDuaGiaiThuongKhenThuong.sql) | Mã danh hiệu thi đua, danh hiệu vinh dự và giải thưởng nhà nước, hình thức khen thưởng |
| 3 | `p_SoQuyetDinhKhenThuong` | VARCHAR(100) | Có | | Số quyết định khen thưởng |
| 4 | `p_MaPhuongThucKhenThuong` | INT | Có | [`DM_PhuongThucKhenThuong(Ma)`](../../danh_muc/tables/DM_PhuongThucKhenThuong.sql) | Mã phương thức khen thưởng |
| 5 | `p_NamKhenThuong` | INT | Có | | Năm khen thưởng |
| 6 | `p_MaCapKhenThuong` | INT | Có | [`DM_CapKhenThuong(Ma)`](../../danh_muc/tables/DM_CapKhenThuong.sql) | Mã cấp khen thưởng |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | Trạng thái: `INSERTED`, `UPDATED` hoặc lỗi bắt đầu bằng `ERROR\|...` |
| 2 | `ID` | INT | ID của bản ghi trong bảng `ThiDuaKhenThuong` (nếu thành công) |

---

## VII. [FN_Import_KhoaHoc](../functions/import/FN_Import_KhoaHoc.sql)

### Mô tả
Import danh sách khóa học. Hàm thực hiện kiểm tra trùng lặp theo (TuNam, DenNam). Nếu đã tồn tại sẽ cập nhật (Update), nếu chưa sẽ thêm mới (Insert).

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_TuNam` | INT | Có | | Từ năm |
| 2 | `p_DenNam` | INT | Có | | Đến năm |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | Trạng thái: `INSERTED`, `UPDATED` hoặc lỗi bắt đầu bằng `ERROR\|...` |
| 2 | `ID` | INT | ID của bản ghi trong bảng `KhoaHoc` (nếu thành công) |

---

## VIII. [FN_Import_VanBanTuChu](../functions/import/FN_Import_VanBanTuChu.sql)

### Mô tả
Import danh sách văn bản triển khai thực hiện quyền tự chủ. Yêu cầu các mã danh mục phải tồn tại trong hệ thống.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_TenVanBan` | VARCHAR(500) | Có | | Tên văn bản tự chủ |
| 2 | `p_MaLoaiVanBan` | VARCHAR(2) | Có | [`DM_LoaiVanBan(Ma)`](../../danh_muc/tables/DM_LoaiVanBan.sql) | Mã loại văn bản tự chủ |
| 3 | `p_QuyetDinhBanHanh` | VARCHAR(100) | Có | | Quyết định ban hành |
| 4 | `p_NoiDungVanBan` | TEXT | Không | | Nội dung văn bản |
| 5 | `p_CoQuanBanHanhQuyetDinh` | VARCHAR(500) | Không | | Cơ quan ban hành quyết định |
| 6 | `p_NgayBanHanhQuyetDinh` | VARCHAR(10) | Không | | Ngày ban hành quyết định |
| 7 | `p_MaTrangThaiVanBan` | INT | Không | [`DM_TrangThaiVanBan(Ma)`](../../danh_muc/tables/DM_TrangThaiVanBan.sql) | Mã trạng thái văn bản |
| 8 | `p_NgayChuyenTrangThai` | VARCHAR(10) | Không | | Ngày chuyển trạng thái |
| 9 | `p_TuNam` | INT | Không | | Từ năm |
| 10 | `p_DenNam` | INT | Không | | Đến năm |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | Trạng thái: `INSERTED`, `UPDATED` hoặc lỗi bắt đầu bằng `ERROR\|...` |
| 2 | `ID` | INT | ID của bản ghi trong bảng `VanBanTuChu` (nếu thành công) |

---

## IX. [FN_Import_HoiDongTruong](../functions/import/FN_Import_HoiDongTruong.sql)

### Mô tả
Import danh sách thành viên Hội đồng trường. Yêu cầu cán bộ phải tồn tại trong hệ thống (kiểm tra qua số CCCD). Hàm thực hiện validate các mã danh mục.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CMND/ CCCD/ Hộ chiếu |
| 2 | `p_MaChucDanhHoiDong` | INT | Có | [`DM_ChucDanhHoiDong(Ma)`](../../danh_muc/tables/DM_ChucDanhHoiDong.sql) | Mã chức danh hội đồng |
| 3 | `p_SoQuyetDinh` | VARCHAR(100) | Có | | Số quyết định |
| 4 | `p_NgayRaQuyetDinh` | VARCHAR(10) | Có | | Ngày tháng năm ban hành quyết định |
| 5 | `p_DonViKyQuyetDinh` | VARCHAR(200) | Có | | Đơn vị ký ban hành quyết định |
| 6 | `p_MaTrangThaiLamViec` | INT | Có | [`DM_TrangThaiLamViec(Ma)`](../../danh_muc/tables/DM_TrangThaiLamViec.sql) | Mã trạng thái làm việc |
| 7 | `p_ThoiHanChucDanh` | VARCHAR(100) | Không | | Thời hạn chức danh |
| 8 | `p_NgayChuyenTrangThai` | VARCHAR(10) | Không | | Ngày chuyển trạng thái |
| 9 | `p_FileMinhChung` | TEXT | Không | | File minh chứng (Link, file Scan) |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | Trạng thái: `INSERTED`, `UPDATED` hoặc lỗi bắt đầu bằng `ERROR\|...` |
| 2 | `ID` | INT | ID của bản ghi trong bảng `HoiDongTruong` (nếu thành công) |

---

## X. [FN_Import_BanGiamHieu](../functions/import/FN_Import_BanGiamHieu.sql)

### Mô tả
Import danh sách thành viên Ban giám hiệu. Yêu cầu cán bộ phải tồn tại trong hệ thống (kiểm tra qua số CCCD). Hàm thực hiện validate các mã danh mục.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CMND/ CCCD/ Hộ chiếu |
| 2 | `p_MaChucVu` | INT | Có | [`DM_ChucVuCoQuanCongTac(Ma)`](../../danh_muc/tables/DM_ChucVuCoQuanCongTac.sql) | Mã chức vụ |
| 3 | `p_SoQuyetDinhThanhLap` | VARCHAR(100) | Có | | Số quyết định thành lập |
| 4 | `p_NgayRaQuyetDinh` | VARCHAR(10) | Có | | Ngày tháng năm ban hành quyết định |
| 5 | `p_MaTrangThaiLamViec` | INT | Có | [`DM_TrangThaiLamViec(Ma)`](../../danh_muc/tables/DM_TrangThaiLamViec.sql) | Mã trạng thái làm việc |
| 6 | `p_NoiBanHanhQuyetDinh` | VARCHAR(200) | Không | | Nơi ban hành quyết định |
| 7 | `p_ThoiHanChucVu` | VARCHAR(100) | Không | | Thời hạn chức vụ |
| 8 | `p_NgayChuyenTrangThai` | VARCHAR(10) | Không | | Ngày chuyển trạng thái |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | Trạng thái: `INSERTED`, `UPDATED` hoặc lỗi bắt đầu bằng `ERROR\|...` |
| 2 | `ID` | INT | ID của bản ghi trong bảng `BanGiamHieu` (nếu thành công) |

---

## XI. [FN_Import_BanKiemSoat](../functions/import/FN_Import_BanKiemSoat.sql)

### Mô tả
Import danh sách thành viên Ban kiểm soát. Yêu cầu cán bộ phải tồn tại trong hệ thống (kiểm tra qua số CCCD). Hàm thực hiện validate các mã danh mục.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CMND/ CCCD/ Hộ chiếu |
| 2 | `p_MaChucDanhHoiDong` | INT | Có | [`DM_ChucDanhHoiDong(Ma)`](../../danh_muc/tables/DM_ChucDanhHoiDong.sql) | Mã chức danh trong ban |
| 3 | `p_SoQuyetDinh` | VARCHAR(100) | Có | | Số quyết định |
| 4 | `p_NgayRaQuyetDinh` | VARCHAR(10) | Có | | Ngày tháng năm ban hành quyết định |
| 5 | `p_MaTrangThaiLamViec` | INT | Có | [`DM_TrangThaiLamViec(Ma)`](../../danh_muc/tables/DM_TrangThaiLamViec.sql) | Mã trạng thái làm việc |
| 6 | `p_NgayChuyenTrangThai` | VARCHAR(10) | Không | | Ngày chuyển trạng thái |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | Trạng thái: `INSERTED`, `UPDATED` hoặc lỗi bắt đầu bằng `ERROR\|...` |
| 2 | `ID` | INT | ID của bản ghi trong bảng `BanKiemSoat` (nếu thành công) |

---

## XII. [FN_Import_HoiDongKhoaHocDaoTao](../functions/import/FN_Import_HoiDongKhoaHocDaoTao.sql)

### Mô tả
Import danh sách thành viên Hội đồng khoa học đào tạo. Yêu cầu cán bộ phải tồn tại trong hệ thống (kiểm tra qua số CCCD). Hàm thực hiện validate các mã danh mục.

> [!IMPORTANT]
> Khi cập nhật bản ghi đã tồn tại (UPSERT) và có thay đổi `MaTrangThaiLamViec`, `NgayChuyenTrangThai` là bắt buộc.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CMND/ CCCD/ Hộ chiếu |
| 2 | `p_MaChucDanhHoiDong` | INT | Có | [`DM_ChucDanhHoiDong(Ma)`](../../danh_muc/tables/DM_ChucDanhHoiDong.sql) | Mã chức danh hội đồng |
| 3 | `p_SoQuyetDinh` | VARCHAR(100) | Có | | Số quyết định |
| 4 | `p_NgayRaQuyetDinh` | VARCHAR(10) | Có | | Ngày tháng năm ban hành quyết định |
| 5 | `p_MaTrangThaiLamViec` | INT | Có | [`DM_TrangThaiLamViec(Ma)`](../../danh_muc/tables/DM_TrangThaiLamViec.sql) | Mã trạng thái làm việc |
| 6 | `p_NgayChuyenTrangThai` | VARCHAR(10) | Không | | Ngày chuyển trạng thái |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | Trạng thái: `INSERTED`, `UPDATED` hoặc lỗi bắt đầu bằng `ERROR\|...` |
| 2 | `ID` | INT | ID của bản ghi trong bảng `HoiDongKhoaHocDaoTao` (nếu thành công) |

---

## XIII. [FN_Import_CoDongGopVon](../functions/import/FN_Import_CoDongGopVon.sql)

### Mô tả
Import danh sách cổ đông góp vốn. Hàm thực hiện kiểm tra trùng lặp theo tên cá nhân/tổ chức. Nếu đã tồn tại sẽ cập nhật (Update), nếu chưa sẽ thêm mới (Insert).

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_TenCaNhanToChuc` | VARCHAR(200) | Có | | Tên cá nhân, tổ chức góp vốn |
| 2 | `p_TyLeGopVon` | DECIMAL(5,2) | Có | | Tỷ lệ góp vốn (%) |
| 3 | `p_SoCCCD` | VARCHAR(20) | Không | | Số CMND/ CCCD/ Hộ chiếu |
| 4 | `p_DiaChi` | VARCHAR(500) | Không | | Địa chỉ |
| 5 | `p_NgayGopVon` | VARCHAR(10) | Không | | Ngày góp vốn |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | Trạng thái: `INSERTED`, `UPDATED` hoặc lỗi bắt đầu bằng `ERROR\|...` |
| 2 | `ID` | INT | ID của bản ghi trong bảng `CoDongGopVon` (nếu thành công) |

---
*Cập nhật lần cuối: 23/01/2026*
