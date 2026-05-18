# Views PostgreSQL - Module Cơ sở giáo dục

Tài liệu mô tả các PostgreSQL Views để đọc và hiển thị dữ liệu cơ sở giáo dục.

> [!NOTE]
> Tất cả Views đều hiển thị dữ liệu như file import mẫu (excel).

---

## Tổng quan Views

| # | View | Sheet | Mô tả |
|---|------|-------|-------|
| 1 | [V_DonViLienKetDaoTao](#i-v_donvilienketdaotao) | DVLKDT | Đơn vị liên kết đào tạo giáo dục |
| 2 | [V_LichSuDoiTenTruong](#ii-v_lichsudoitentruong) | LSDT | Danh sách lịch sử đổi tên trường |
| 3 | [V_DauMoiLienHe](#iii-v_daumoilienhe) | DMLH | Danh sách đầu mối liên hệ |
| 4 | [V_ThongTinKiemDinh_CSGD](#iv-v_thongtinkiemdinh_csgd) | TTKD | Thông tin kiểm định |
| 5 | [V_CoCauToChuc](#v-v_cocautochuc) | CCTC | Thông tin cơ cấu tổ chức |
| 6 | [V_ThiDuaKhenThuong](#vi-v_thiduakhenthuong) | TDKT | Danh hiệu thi đua, giải thưởng, khen thưởng |
| 7 | [V_KhoaHoc](#vii-v_khoahoc) | KHOAHOC | Danh sách khóa học |
| 8 | [V_VanBanTuChu](#viii-v_vanbantuchu) | VBTC | Danh sách văn bản triển khai quyền thực hiện quyền tự chủ |
| 9 | [V_HoiDongTruong](#ix-v_hoidongtruong) | HDT | Danh sách hội đồng trường |
| 10 | [V_BanGiamHieu](#x-v_bangiamhieu) | BGH | Danh sách ban giám hiệu |
| 11 | [V_BanKiemSoat](#xi-v_bankiemsoat) | BKS | Danh sách ban kiểm soát |
| 12 | [V_HoiDongKhoaHocDaoTao](#xii-v_hoidongkhoahocdaotao) | HDKH | Danh sách hội đồng khoa học đào tạo |
| 13 | [V_CoDongGopVon](#xiii-v_codonggopvon) | CD | Danh sách cổ đông góp vốn |

---

## I. [V_DonViLienKetDaoTao](../views/V_DonViLienKetDaoTao.sql)

Hiển thị thông tin đơn vị liên kết đào tạo giáo dục.

```sql
SELECT * FROM V_DonViLienKetDaoTao;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID bản ghi |
| 2 | MaDonViLienKet | VARCHAR | Mã đơn vị liên kết |
| 3 | TenDonViLienKet | VARCHAR | Tên đơn vị liên kết |
| 4 | DiaChi | VARCHAR | Địa chỉ |
| 5 | DienThoai | VARCHAR | Điện thoại |
| 6 | LoaiLienKet | VARCHAR | Loại liên kêt |

---

## II. [V_LichSuDoiTenTruong](../views/V_LichSuDoiTenTruong.sql)

Hiển thị thông tin lịch sử đổi tên trường.

```sql
SELECT * FROM V_LichSuDoiTenTruong;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID bản ghi |
| 2 | TenTruongCu | VARCHAR | Tên trường cũ |
| 3 | TenTruongCuTiengAnh | VARCHAR | Tên trường cũ tiếng Anh |
| 4 | SoQuyetDinhDoiTen | VARCHAR | Số quyết định đổi tên |
| 5 | NgayKyQuyetDinhDoiTen | VARCHAR | Ngày tháng năm ký quyết định đổi tên |

---

## III. [V_DauMoiLienHe](../views/V_DauMoiLienHe.sql)

Hiển thị thông tin đầu mối liên hệ.

```sql
SELECT * FROM V_DauMoiLienHe;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID bản ghi |
| 2 | LoaiDauMoiLienHe | VARCHAR | Loại đầu mối liên hệ |
| 3 | HoTen | VARCHAR | Họ tên |
| 4 | ChucVu | VARCHAR | Chức vụ |
| 5 | SoDienThoai | VARCHAR | Số điện thoại |
| 6 | Email | VARCHAR | Email |

---

## IV. [V_ThongTinKiemDinh_CSGD](../views/V_ThongTinKiemDinh.sql)

Hiển thị thông tin kiểm định cơ sở giáo dục.

```sql
SELECT * FROM V_ThongTinKiemDinh_CSGD;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID bản ghi |
| 2 | ToChucKiemDinh | VARCHAR | Tổ chức kiểm định |
| 3 | KetQuaKiemDinh | VARCHAR | Kết quả kiểm định |
| 4 | SoQuyetDinhKiemDinh | VARCHAR | Số quyết định kiểm định |
| 5 | NgayCapChungNhanKiemDinh | VARCHAR | Ngày tháng năm cấp chứng nhận kiểm định |
| 6 | ThoiHanKiemDinh | VARCHAR | Thời hạn kiểm định |

---

## V. [V_CoCauToChuc](../views/V_CoCauToChuc.sql)

Hiển thị thông tin cơ cấu tổ chức, bao gồm tên loại phòng ban và trạng thái hoạt động.

```sql
SELECT * FROM V_CoCauToChuc;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID bản ghi |
| 2 | MaPhongBan | VARCHAR | Mã phòng ban, đơn vị |
| 3 | LoaiPhongBan | VARCHAR | Loại phòng ban |
| 4 | MaPhongBanCha | VARCHAR | Mã phòng ban đơn vị cha |
| 5 | TenPhongBan | VARCHAR | Tên phòng ban, đơn vị |
| 6 | SoQuyetDinhThanhLap | VARCHAR | Số quyết định thành lập |
| 7 | NgayRaQuyetDinh | VARCHAR | Ngày ra quyết định |
| 8 | TrangThaiHoatDong | VARCHAR | Trạng thái hoạt động |
| 9 | MaDinhDanhDienTu | VARCHAR | Mã định danh điện tử |

---

## VI. [V_ThiDuaKhenThuong](../views/V_ThiDuaKhenThuong.sql)

Hiển thị thông tin thi đua, giải thưởng, khen thưởng.

```sql
SELECT * FROM V_ThiDuaKhenThuong;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID bản ghi |
| 2 | LoaiDanhHieu | VARCHAR | Loại danh hiệu thi đua, giải thưởng, khen thưởng |
| 3 | DanhHieuKhenThuong | VARCHAR | Danh hiệu thi đua, danh hiệu vinh dự và giải thưởng nhà nước, hình thức khen thưởng |
| 4 | SoQuyetDinhKhenThuong | VARCHAR | Số quyết định khen thưởng |
| 5 | PhuongThucKhenThuong | VARCHAR | Phương thức khen thưởng |
| 6 | NamKhenThuong | INT | Năm khen thưởng |
| 7 | CapKhenThuong | VARCHAR | Cấp khen thưởng |

---

## VII. [V_KhoaHoc](../views/V_KhoaHoc.sql)

Hiển thị thông tin khóa học.

```sql
SELECT * FROM V_KhoaHoc;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID bản ghi |
| 2 | TuNam | INT | Từ năm |
| 3 | DenNam | INT | Đến năm |

---

## VIII. [V_VanBanTuChu](../views/V_VanBanTuChu.sql)

Hiển thị thông tin văn bản triển khai thực hiện quyền tự chủ.

```sql
SELECT * FROM V_VanBanTuChu;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID bản ghi |
| 2 | TenVanBan | VARCHAR | Tên văn bản tự chủ |
| 3 | LoaiVanBan | VARCHAR | Loại văn bản tự chủ |
| 4 | NoiDungVanBan | TEXT | Nội dung văn bản |
| 5 | QuyetDinhBanHanh | VARCHAR | Quyết định ban hành |
| 6 | CoQuanBanHanhQuyetDinh | VARCHAR | Cơ quan ban hành quyết định |
| 7 | NgayBanHanhQuyetDinh | VARCHAR | Ngày ban hành quyết định |
| 8 | TrangThaiVanBan | VARCHAR | Trạng thái văn bản |
| 9 | NgayChuyenTrangThai | VARCHAR | Ngày chuyển trạng thái |
| 10 | TuNam | INT | Từ năm |
| 11 | DenNam | INT | Đến năm |

---

## IX. [V_HoiDongTruong](../views/V_HoiDongTruong.sql)

Hiển thị danh sách thành viên Hội đồng trường, bao gồm thông tin cán bộ, chức danh hội đồng và trạng thái làm việc.

```sql
SELECT * FROM V_HoiDongTruong;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID bản ghi |
| 2 | SoCCCD | VARCHAR | Số CMND/ CCCD/ Hộ chiếu |
| 3 | ChucDanhHoiDong | VARCHAR | Chức danh hội đồng |
| 4 | SoQuyetDinh | VARCHAR | Số quyết định |
| 5 | NgayRaQuyetDinh | VARCHAR | Ngày tháng năm ban hành quyết định |
| 6 | DonViKyQuyetDinh | VARCHAR | Đơn vị ký ban hành quyết định |
| 7 | TrangThaiLamViec | VARCHAR | Trạng thái làm việc |
| 8 | NgayChuyenTrangThai | VARCHAR | Ngày chuyển trạng thái |
| 9 | FileMinhChung | TEXT | File minh chứng (Link,file Scan) |
| 10 | ThoiHanChucDanh | VARCHAR | Thời hạn chức danh |

---

## X. [V_BanGiamHieu](../views/V_BanGiamHieu.sql)

Hiển thị danh sách thành viên Ban giám hiệu, bao gồm thông tin cán bộ, chức vụ và trạng thái làm việc.

```sql
SELECT * FROM V_BanGiamHieu;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID bản ghi |
| 2 | SoCCCD | VARCHAR | Số CMND/ CCCD/ Hộ chiếu |
| 3 | ChucVu | VARCHAR | Chức vụ |
| 4 | SoQuyetDinhThanhLap | VARCHAR | Số quyết định thành lập |
| 5 | NgayRaQuyetDinh | VARCHAR | Ngày tháng năm ban hành quyết định |
| 6 | TrangThaiLamViec | VARCHAR | Trạng thái làm việc |
| 7 | NgayChuyenTrangThai | VARCHAR | Ngày chuyển trạng thái |
| 8 | NoiBanHanhQuyetDinh | VARCHAR | Nơi ban hành quyết định |
| 9 | ThoiHanChucVu | VARCHAR | Thời hạn chức vụ |

---

## XI. [V_BanKiemSoat](../views/V_BanKiemSoat.sql)

Hiển thị danh sách thành viên Ban kiểm soát, bao gồm thông tin cán bộ, chức danh hội đồng và trạng thái làm việc.

```sql
SELECT * FROM V_BanKiemSoat;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID bản ghi |
| 2 | SoCCCD | VARCHAR | Số CMND/ CCCD/ Hộ chiếu |
| 3 | ChucDanhHoiDong | VARCHAR | Chức danh trong ban |
| 4 | SoQuyetDinh | VARCHAR | Số quyết định |
| 5 | NgayRaQuyetDinh | VARCHAR | Ngày tháng năm ban hành quyết định |
| 6 | TrangThaiLamViec | VARCHAR | Trạng thái làm việc |
| 7 | NgayChuyenTrangThai | VARCHAR | Ngày chuyển trạng thái |

---

## XII. [V_HoiDongKhoaHocDaoTao](../views/V_HoiDongKhoaHocDaoTao.sql)

Hiển thị danh sách thành viên Hội đồng khoa học đào tạo, bao gồm thông tin cán bộ, chức danh hội đồng và trạng thái làm việc.

```sql
SELECT * FROM V_HoiDongKhoaHocDaoTao;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID bản ghi |
| 2 | SoCCCD | VARCHAR | Số CMND/ CCCD/ Hộ chiếu |
| 3 | ChucDanhHoiDong | VARCHAR | Chức danh hội đồng |
| 4 | SoQuyetDinh | VARCHAR | Số quyết định |
| 5 | NgayRaQuyetDinh | VARCHAR | Ngày tháng năm ban hành quyết định |
| 6 | TrangThaiLamViec | VARCHAR | Trạng thái làm việc |
| 7 | NgayChuyenTrangThai | VARCHAR | Ngày chuyển trạng thái |

---

## XIII. [V_CoDongGopVon](../views/V_CoDongGopVon.sql)

Hiển thị danh sách cổ đông góp vốn.

```sql
SELECT * FROM V_CoDongGopVon;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID bản ghi |
| 2 | TenCaNhanToChuc | VARCHAR | Tên cá nhân, tổ chức góp vốn |
| 3 | SoCCCD | VARCHAR | Số CMND/ CCCD/ Hộ chiếu |
| 4 | DiaChi | VARCHAR | Địa chỉ |
| 5 | TyLeGopVon | DECIMAL | Tỷ lệ góp vốn (%) |
| 6 | NgayGopVon | VARCHAR | Ngày góp vốn |

---
*Cập nhật lần cuối: 19/01/2026*
