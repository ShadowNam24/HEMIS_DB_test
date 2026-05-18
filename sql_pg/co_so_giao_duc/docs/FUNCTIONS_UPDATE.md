# Functions Update PostgreSQL - Module Cơ sở giáo dục

Tài liệu chi tiết về các hàm Update dữ liệu cho module Cơ sở giáo dục.
Các hàm Update yêu cầu ID của bản ghi cần cập nhật và các tham số tùy chọn tương ứng với các trường dữ liệu. Nếu tham số được truyền vào là `NULL` (hoặc rỗng đối với chuỗi), giá trị cũ trong cơ sở dữ liệu sẽ được giữ nguyên (không thay đổi).

## Tổng quan

| # | Function | Sheet | Mô tả |
|---|----------|-------|-------|
| 1 | [FN_Update_DonViLienKetDaoTao](#i-fn_update_donvilienketdaotao) | DVLKDT | Cập nhật thông tin Đơn vị liên kết đào tạo |
| 2 | [FN_Update_LichSuDoiTenTruong](#ii-fn_update_lichsudoitentruong) | LSDT | Cập nhật thông tin Lịch sử đổi tên trường |
| 3 | [FN_Update_DauMoiLienHe](#iii-fn_update_daumoilienhe) | DMLH | Cập nhật thông tin Đầu mối liên hệ |
| 4 | [FN_Update_ThongTinKiemDinh_CSGD](#iv-fn_update_thongtinkiemdinh_csgd) | TTKD | Cập nhật thông tin kiểm định cơ sở giáo dục |
| 5 | [FN_Update_CoCauToChuc](#v-fn_update_cocautochuc) | CCTC | Cập nhật thông tin Cơ cấu tổ chức |
| 6 | [FN_Update_ThiDuaKhenThuong](#vi-fn_update_thiduakhenthuong) | TDKT | Cập nhật thông tin Thi đua khen thưởng |
| 7 | [FN_Update_KhoaHoc](#vii-fn_update_khoahoc) | KHOAHOC | Cập nhật thông tin Khóa học |
| 8 | [FN_Update_VanBanTuChu](#viii-fn_update_vanbantuchu) | VBTC | Cập nhật thông tin Văn bản tự chủ |
| 9 | [FN_Update_HoiDongTruong](#ix-fn_update_hoidongtruong) | HDT | Cập nhật thông tin Hội đồng trường |
| 10 | [FN_Update_BanGiamHieu](#x-fn_update_bangiamhieu) | BGH | Cập nhật thông tin Ban giám hiệu |
| 11 | [FN_Update_BanKiemSoat](#xi-fn_update_bankiemsoat) | BKS | Cập nhật thông tin Ban kiểm soát |
| 12 | [FN_Update_HoiDongKhoaHocDaoTao](#xii-fn_update_hoidongkhoahocdaotao) | HDKH | Cập nhật thông tin Hội đồng khoa học đào tạo |
| 13 | [FN_Update_CoDongGopVon](#xiii-fn_update_codonggopvon) | CD | Cập nhật thông tin Cổ đông góp vốn |

---

## I. [FN_Update_DonViLienKetDaoTao](../functions/update/FN_Update_DonViLienKetDaoTao.sql)

### Mô tả
Cập nhật thông tin đơn vị liên kết đào tạo.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần cập nhật |
| 2 | `p_MaDonViLienKet` | VARCHAR(50) | Không | | Mã đơn vị liên kết |
| 3 | `p_TenDonViLienKet` | VARCHAR(500) | Không | | Tên đơn vị liên kết |
| 4 | `p_DiaChi` | VARCHAR(500) | Không | | Địa chỉ |
| 5 | `p_DienThoai` | VARCHAR(20) | Không | | Điện thoại |
| 6 | `p_MaLoaiLienKet` | VARCHAR(2) | Không | [`DM_LoaiLienKet(Ma)`](../../danh_muc/tables/DM_LoaiLienKet.sql) | Mã loại liên kết |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `DonViLienKetDaoTao` đã cập nhật |

---

## II. [FN_Update_LichSuDoiTenTruong](../functions/update/FN_Update_LichSuDoiTenTruong.sql)

### Mô tả
Cập nhật thông tin lịch sử đổi tên trường.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần cập nhật |
| 2 | `p_TenTruongCu` | VARCHAR(500) | Không | | Tên trường cũ |
| 3 | `p_TenTruongCuTiengAnh` | VARCHAR(500) | Không | | Tên trường cũ tiếng Anh |
| 4 | `p_SoQuyetDinhDoiTen` | VARCHAR(100) | Không | | Số quyết định đổi tên |
| 5 | `p_NgayKyQuyetDinhDoiTen` | VARCHAR(10) | Không | | Ngày tháng năm ký quyết định đổi tên |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `LichSuDoiTenTruong` đã cập nhật |

---

## III. [FN_Update_DauMoiLienHe](../functions/update/FN_Update_DauMoiLienHe.sql)

### Mô tả
Cập nhật thông tin đầu mối liên hệ.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần cập nhật |
| 2 | `p_MaLoaiDauMoi` | INT | Không | [`DM_MaDauMoiLienHe(Ma)`](../../danh_muc/tables/DM_MaDauMoiLienHe.sql) | Mã loại đầu mối liên hệ |
| 3 | `p_HoTen` | VARCHAR(200) | Không | | Họ tên |
| 4 | `p_ChucVu` | VARCHAR(200) | Không | | Chức vụ |
| 5 | `p_SoDienThoai` | VARCHAR(20) | Không | | Số điện thoại |
| 6 | `p_Email` | VARCHAR(100) | Không | | Email |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `DauMoiLienHe` đã cập nhật |

---

## IV. [FN_Update_ThongTinKiemDinh_CSGD](../functions/update/FN_Update_ThongTinKiemDinh_CSGD.sql)

### Mô tả
Cập nhật thông tin kiểm định cơ sở giáo dục.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần cập nhật |
| 2 | `p_MaToChucKiemDinh` | VARCHAR(50) | Không | [`DM_ToChucKiemDinh(Ma)`](../../danh_muc/tables/DM_ToChucKiemDinh.sql) | Mã tổ chức kiểm định |
| 3 | `p_MaKetQuaKiemDinh` | VARCHAR(2) | Không | [`DM_KetQuaKiemDinh(Ma)`](../../danh_muc/tables/DM_KetQuaKiemDinh.sql) | Mã kết quả kiểm định |
| 4 | `p_SoQuyetDinhKiemDinh` | VARCHAR(100) | Không | | Số quyết định kiểm định |
| 5 | `p_NgayCapChungNhanKiemDinh` | VARCHAR(10) | Không | | Ngày tháng năm cấp chứng nhận kiểm định |
| 6 | `p_ThoiHanKiemDinh` | VARCHAR(10) | Không | | Thời hạn kiểm định |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `ThongTinKiemDinh_CSGD` đã cập nhật |

---

## V. [FN_Update_CoCauToChuc](../functions/update/FN_Update_CoCauToChuc.sql)

### Mô tả
Cập nhật thông tin cơ cấu tổ chức.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần cập nhật |
| 2 | `p_MaPhongBan` | VARCHAR(50) | Không | | Mã phòng ban, đơn vị |
| 3 | `p_TenPhongBan` | VARCHAR(500) | Không | | Tên phòng ban, đơn vị |
| 4 | `p_MaLoaiPhongBan` | VARCHAR(50) | Không | [`DM_LoaiPhongBan(Ma)`](../../danh_muc/tables/DM_LoaiPhongBan.sql) | Mã loại phòng ban |
| 5 | `p_MaPhongBanCha` | VARCHAR(50) | Không | [`CoCauToChuc(MaPhongBan)`](../tables/CoCauToChuc.sql) | Mã phòng ban đơn vị cha |
| 6 | `p_SoQuyetDinhThanhLap` | VARCHAR(100) | Không | | Số quyết định thành lập |
| 7 | `p_NgayRaQuyetDinh` | VARCHAR(10) | Không | | Ngày ra quyết định |
| 8 | `p_MaTrangThaiHoatDong` | INT | Không | [`DM_TrangThaiHoatDong(Ma)`](../../danh_muc/tables/DM_TrangThaiHoatDong.sql) | Mã trạng thái hoạt động |
| 9 | `p_MaDinhDanhDienTu` | VARCHAR(100) | Không | | Mã định danh điện tử |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `CoCauToChuc` đã cập nhật |

---

## VI. [FN_Update_ThiDuaKhenThuong](../functions/update/FN_Update_ThiDuaKhenThuong.sql)

### Mô tả
Cập nhật thông tin thi đua, giải thưởng, khen thưởng.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần cập nhật |
| 2 | `p_MaLoaiDanhHieu` | INT | Không | [`DM_LoaiThiDuaGiaiThuong(Ma)`](../../danh_muc/tables/DM_LoaiThiDuaGiaiThuong.sql) | Mã loại danh hiệu thi đua, giải thưởng, khen thưởng |
| 3 | `p_DanhHieuKhenThuongID` | INT | Không | [`DM_ThiDuaGiaiThuongKhenThuong(ID)`](../../danh_muc/tables/DM_ThiDuaGiaiThuongKhenThuong.sql) | Mã danh hiệu thi đua, danh hiệu vinh dự và giải thưởng nhà nước, hình thức khen thưởng |
| 4 | `p_SoQuyetDinhKhenThuong` | VARCHAR(100) | Không | | Số quyết định khen thưởng |
| 5 | `p_MaPhuongThucKhenThuong` | INT | Không | [`DM_PhuongThucKhenThuong(Ma)`](../../danh_muc/tables/DM_PhuongThucKhenThuong.sql) | Mã phương thức khen thưởng |
| 6 | `p_NamKhenThuong` | INT | Không | | Năm khen thưởng |
| 7 | `p_MaCapKhenThuong` | INT | Không | [`DM_CapKhenThuong(Ma)`](../../danh_muc/tables/DM_CapKhenThuong.sql) | Mã cấp khen thưởng |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `ThiDuaKhenThuong` đã cập nhật |

---

## VII. [FN_Update_KhoaHoc](../functions/update/FN_Update_KhoaHoc.sql)

### Mô tả
Cập nhật thông tin khóa học.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần cập nhật |
| 2 | `p_TuNam` | INT | Không | | Từ năm |
| 3 | `p_DenNam` | INT | Không | | Đến năm |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `KhoaHoc` đã cập nhật |

---

## VIII. [FN_Update_VanBanTuChu](../functions/update/FN_Update_VanBanTuChu.sql)

### Mô tả
Cập nhật thông tin văn bản tự chủ.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần cập nhật |
| 2 | `p_TenVanBan` | VARCHAR(500) | Không | | Tên văn bản tự chủ |
| 3 | `p_MaLoaiVanBan` | VARCHAR(2) | Không | [`DM_LoaiVanBan(Ma)`](../../danh_muc/tables/DM_LoaiVanBan.sql) | Mã loại văn bản tự chủ |
| 4 | `p_NoiDungVanBan` | TEXT | Không | | Nội dung văn bản |
| 5 | `p_QuyetDinhBanHanh` | VARCHAR(100) | Không | | Quyết định ban hành |
| 6 | `p_CoQuanBanHanhQuyetDinh` | VARCHAR(500) | Không | | Cơ quan ban hành quyết định |
| 7 | `p_NgayBanHanhQuyetDinh` | VARCHAR(10) | Không | | Ngày ban hành quyết định |
| 8 | `p_MaTrangThaiVanBan` | INT | Không | [`DM_TrangThaiVanBan(Ma)`](../../danh_muc/tables/DM_TrangThaiVanBan.sql) | Mã trạng thái văn bản |
| 9 | `p_NgayChuyenTrangThai` | VARCHAR(10) | Không | | Ngày chuyển trạng thái |
| 10 | `p_TuNam` | INT | Không | | Từ năm |
| 11 | `p_DenNam` | INT | Không | | Đến năm |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `VanBanTuChu` đã cập nhật |

---

## IX. [FN_Update_HoiDongTruong](../functions/update/FN_Update_HoiDongTruong.sql)

### Mô tả
Cập nhật thông tin thành viên Hội đồng trường.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần cập nhật |
| 2 | `p_SoCCCD` | VARCHAR(20) | Không | | Số CMND/ CCCD/ Hộ chiếu |
| 3 | `p_MaChucDanhHoiDong` | INT | Không | [`DM_ChucDanhHoiDong(Ma)`](../../danh_muc/tables/DM_ChucDanhHoiDong.sql) | Mã chức danh hội đồng |
| 4 | `p_SoQuyetDinh` | VARCHAR(100) | Không | | Số quyết định |
| 5 | `p_NgayRaQuyetDinh` | VARCHAR(10) | Không | | Ngày tháng năm ban hành quyết định |
| 6 | `p_DonViKyQuyetDinh` | VARCHAR(200) | Không | | Đơn vị ký ban hành quyết định |
| 7 | `p_ThoiHanChucDanh` | VARCHAR(100) | Không | | Thời hạn chức danh |
| 8 | `p_MaTrangThaiLamViec` | INT | Không | [`DM_TrangThaiLamViec(Ma)`](../../danh_muc/tables/DM_TrangThaiLamViec.sql) | Mã trạng thái làm việc |
| 9 | `p_NgayChuyenTrangThai` | VARCHAR(10) | Không | | Ngày chuyển trạng thái |
| 10 | `p_FileMinhChung` | TEXT | Không | | File minh chứng (Link, file Scan) |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `HoiDongTruong` đã cập nhật |

---

## X. [FN_Update_BanGiamHieu](../functions/update/FN_Update_BanGiamHieu.sql)

### Mô tả
Cập nhật thông tin thành viên Ban giám hiệu.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần cập nhật |
| 2 | `p_SoCCCD` | VARCHAR(20) | Không | | Số CMND/ CCCD/ Hộ chiếu |
| 3 | `p_MaChucVu` | INT | Không | [`DM_ChucVuCoQuanCongTac(Ma)`](../../danh_muc/tables/DM_ChucVuCoQuanCongTac.sql) | Mã chức vụ |
| 4 | `p_SoQuyetDinhThanhLap` | VARCHAR(100) | Không | | Số quyết định thành lập |
| 5 | `p_NgayRaQuyetDinh` | VARCHAR(10) | Không | | Ngày tháng năm ban hành quyết định |
| 6 | `p_NoiBanHanhQuyetDinh` | VARCHAR(200) | Không | | Nơi ban hành quyết định |
| 7 | `p_ThoiHanChucVu` | VARCHAR(100) | Không | | Thời hạn chức vụ |
| 8 | `p_MaTrangThaiLamViec` | INT | Không | [`DM_TrangThaiLamViec(Ma)`](../../danh_muc/tables/DM_TrangThaiLamViec.sql) | Mã trạng thái làm việc |
| 9 | `p_NgayChuyenTrangThai` | VARCHAR(10) | Không | | Ngày chuyển trạng thái |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `BanGiamHieu` đã cập nhật |

---

## XI. [FN_Update_BanKiemSoat](../functions/update/FN_Update_BanKiemSoat.sql)

### Mô tả
Cập nhật thông tin thành viên Ban kiểm soát.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần cập nhật |
| 2 | `p_SoCCCD` | VARCHAR(20) | Không | | Số CMND/ CCCD/ Hộ chiếu |
| 3 | `p_MaChucDanhHoiDong` | INT | Không | [`DM_ChucDanhHoiDong(Ma)`](../../danh_muc/tables/DM_ChucDanhHoiDong.sql) | Mã chức danh trong ban |
| 4 | `p_SoQuyetDinh` | VARCHAR(100) | Không | | Số quyết định |
| 5 | `p_NgayRaQuyetDinh` | VARCHAR(10) | Không | | Ngày tháng năm ban hành quyết định |
| 6 | `p_MaTrangThaiLamViec` | INT | Không | [`DM_TrangThaiLamViec(Ma)`](../../danh_muc/tables/DM_TrangThaiLamViec.sql) | Mã trạng thái làm việc |
| 7 | `p_NgayChuyenTrangThai` | VARCHAR(10) | Không | | Ngày chuyển trạng thái |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `BanKiemSoat` đã cập nhật |

---

## XII. [FN_Update_HoiDongKhoaHocDaoTao](../functions/update/FN_Update_HoiDongKhoaHocDaoTao.sql)

### Mô tả
Cập nhật thông tin thành viên Hội đồng khoa học đào tạo.

> [!IMPORTANT]
> Khi thay đổi `MaTrangThaiLamViec`, `NgayChuyenTrangThai` là bắt buộc (nếu trước đó chưa có giá trị trong DB).

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần cập nhật |
| 2 | `p_SoCCCD` | VARCHAR(20) | Không | | Số CMND/ CCCD/ Hộ chiếu |
| 3 | `p_MaChucDanhHoiDong` | INT | Không | [`DM_ChucDanhHoiDong(Ma)`](../../danh_muc/tables/DM_ChucDanhHoiDong.sql) | Mã chức danh hội đồng |
| 4 | `p_SoQuyetDinh` | VARCHAR(100) | Không | | Số quyết định |
| 5 | `p_NgayRaQuyetDinh` | VARCHAR(10) | Không | | Ngày tháng năm ban hành quyết định |
| 6 | `p_MaTrangThaiLamViec` | INT | Không | [`DM_TrangThaiLamViec(Ma)`](../../danh_muc/tables/DM_TrangThaiLamViec.sql) | Mã trạng thái làm việc |
| 7 | `p_NgayChuyenTrangThai` | VARCHAR(10) | Không | | Ngày chuyển trạng thái |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `HoiDongKhoaHocDaoTao` đã cập nhật |

---

## XIII. [FN_Update_CoDongGopVon](../functions/update/FN_Update_CoDongGopVon.sql)

### Mô tả
Cập nhật thông tin cổ đông góp vốn.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi cần cập nhật |
| 2 | `p_TenCaNhanToChuc` | VARCHAR(200) | Không | | Tên cá nhân, tổ chức góp vốn |
| 3 | `p_SoCCCD` | VARCHAR(20) | Không | | Số CMND/ CCCD/ Hộ chiếu |
| 4 | `p_DiaChi` | VARCHAR(500) | Không | | Địa chỉ |
| 5 | `p_TyLeGopVon` | DECIMAL(5,2) | Không | | Tỷ lệ góp vốn (%) |
| 6 | `p_NgayGopVon` | VARCHAR(10) | Không | | Ngày góp vốn |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `CoDongGopVon` đã cập nhật |

---

*Cập nhật lần cuối: 19/01/2026*