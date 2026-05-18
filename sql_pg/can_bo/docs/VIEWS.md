# Views PostgreSQL - Module Cán bộ

Tài liệu mô tả các PostgreSQL Views để đọc và hiển thị dữ liệu cán bộ/giảng viên.

> [!NOTE]
> Tất cả Views đều hiển thị dữ liệu như file import mẫu (excel).

---

## Tổng quan Views

| # | View | Sheet | Mô tả |
|---|------|-------|-------|
| 1 | [V_CanBo](#i-v_canbo) | TT | Danh sách đội ngũ |
| 2 | [V_DonViCongTac](#ii-v_donvicongtac) | DVCT | Danh sách đơn vị công tác/ phòng ban của cán bộ/ giảng viên |
| 3 | [V_GiaoVienQPAN](#iii-v_giaovienqpan) | QPAN | Giáo viên QPAN |
| 4 | [V_GiangVienNuocNgoai](#iv-v_giangviennuocngoai) | GVNN | Giảng viên nước ngoài giảng dạy tại Việt Nam |
| 5 | [V_LinhVucNghienCuuCanBo](#v-v_linhvucnghiencuucanbo) | NCCS | Lĩnh vực nghiên cứu của cán bộ/ giảng viên |
| 6 | [V_QuaTrinhCongTac](#vi-v_quatrinhcongtac) | QTCT | Quá trình công tác của cán bộ/ giảng viên |
| 7 | [V_NganhGiangDay](#vii-v_nganhgiangday) | NGD | Danh sách ngành giảng dạy của cán bộ/ giảng viên |
| 8 | [V_TrinhDoTiengDanToc](#viii-v_trinhdotiengdantoc) | TDT | Trình độ tiếng dân tộc |
| 9 | [V_DonViThinhGiang](#ix-v_donvithinhgiang) | DVTG | Danh sách đơn vị thỉnh giảng của cán bộ/ giảng viên |
| 10 | [V_PhuCap](#x-v_phucap) | PC | Phụ cấp |
| 11 | [V_DienBienLuong](#xi-v_dienbienluong) | DBL | Diễn biến lương |
| 12 | [V_QuaTrinhDaoTao](#xii-v_quatrinhdaotao) | QTDT | Danh sách quá trình đào tạo của cán bộ/ giảng viên |
| 13 | [V_BoiDuongTapHuan](#xiii-v_boiduongtaphuan) | BDTH | Danh sách khóa bồi dưỡng tập huấn tham gia của cán bộ/ giảng viên |
| 14 | [V_HuongDanHocVien](#xiv-v_huongdanhocvien) | HDHV | Danh sách cán bộ/ giảng viên hướng dẫn thành công SV/HV/NCS |
| 15 | [V_KhenThuongCanBo](#xv-v_khenthuongcanbo) | KT | Danh hiệu thi đua, giải thưởng, khen thưởng cán bộ/ giảng viên |
| 16 | [V_KyLuatCanBo](#xvi-v_kyluatcanbo) | KL | Danh sách kỷ luật cán bộ/ giảng viên |
| 17 | [V_DanhGiaXepLoai](#xvii-v_danhgiaxeploai) | DGXL | Đánh giá xếp loại cán bộ, giảng viên |
| 18 | [V_HopDongLaoDong](#xviii-v_hopdonglaodong) | HDLD | Danh sách hợp đồng |
| 19 | [V_HopDongThinhGiang](#xix-v_hopdongthinhgiang) | HDTG | Danh sách hợp đồng thỉnh giảng |
| 20 | [V_DoiTuongChinhSachCanBo](#xx-v_doituongchinhsachcanbo) | DTCS | Đối tượng chính sách |
| 21 | [V_ChucDanhKhoaHocCanBo](#xxi-v_chucdanhkhoahoccanbo) | CDKH | Chức danh khoa học của cán bộ giảng viên |
| 22 | [V_NganhDungTenGiangDay](#xxii-v_nganhdungtengiangday) | DTMN | Ngành đứng tên giảng dạy |

---

## I. [V_CanBo](../views/V_CanBo.sql)

Hiển thị danh sách đội ngũ.

```sql
SELECT * FROM V_CanBo;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | Ho | VARCHAR | Họ |
| 3 | Ten | VARCHAR | Tên |
| 4 | NgaySinh | VARCHAR | Ngày sinh |
| 5 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 6 | MaCanBo | VARCHAR | Mã cán bộ |
| 7 | QuocTich | VARCHAR | Quốc tịch |
| 8 | GioiTinh | VARCHAR | Giới tính |
| 9 | ChucVuCongTac | VARCHAR | Chức vụ công tác |
| 10 | ChucDanhKhoaHoc | VARCHAR | Chức danh khoa học |
| 11 | TrinhDoDaoTao | VARCHAR | Trình độ đào tạo (Cao nhất) |
| 12 | ChuyenMonDaoTao | VARCHAR | Chuyên môn đào tạo |
| 13 | BacSiChuyenKhoaI | VARCHAR | Bác sĩ/ Dược sĩ chuyên khoa I |
| 14 | BacSiChuyenKhoaII | VARCHAR | Bác sĩ/ Dược sĩ chuyên khoa II |
| 15 | SoSoBaoHiem | VARCHAR | Số sổ bảo hiểm xã hội |
| 16 | TinhCuTru | VARCHAR | Tỉnh/ thành phố nơi cư trú |
| 17 | XaPhuongCuTru | VARCHAR | Xã/ phường nơi cư trú |
| 18 | Email | VARCHAR | Email |
| 19 | DienThoai | VARCHAR | Điện thoại |
| 20 | DanToc | VARCHAR | Dân tộc |
| 21 | TonGiao | VARCHAR | Tôn giáo |
| 22 | TrangThaiLamViec | VARCHAR | Trạng thái làm việc |
| 23 | NgayChuyenTrangThai | VARCHAR | Ngày chuyển trạng thái |
| 24 | SoQDTrangThai | VARCHAR | Số quyết định(Nghỉ hưu/Nghỉ việc/Chuyển đến...) |
| 25 | NgayQDTrangThai | VARCHAR | Ngày quyết định(Nghỉ hưu/Nghỉ việc/Chuyển đến...) |
| 26 | HinhThucChuyenDen | VARCHAR | Hình thức chuyển đến |
| 27 | NgayKetThucTamNghi | VARCHAR | Ngày kết thúc tạm nghỉ |
| 28 | ChucDanhNgheNghiep | VARCHAR | Chức danh nghề nghiệp |
| 29 | ChucDanhGiangVien | VARCHAR | Chức danh giảng viên |
| 30 | ChucDanhNghienCuuKH | VARCHAR | Chức danh nghiên cứu khoa học |
| 31 | Ngach | VARCHAR | Ngạch/hạng công chức, viên chức |
| 32 | CoQuanCongTac | VARCHAR | Cơ quan công tác |
| 33 | NgoaiNgu | VARCHAR | Ngoại ngữ |
| 34 | KhungNangLucNgoaiNgu | VARCHAR | Khung năng lực ngoại ngữ |
| 35 | NgayTuyenDung | VARCHAR | Ngày tuyển dụng |
| 36 | TrinhDoLyLuanChinhTri | VARCHAR | Trình độ lý luận chính trị |
| 37 | TrinhDoQuanLyNhaNuoc | VARCHAR | Trình độ quản lý nhà nước |
| 38 | TrinhDoTinHoc | VARCHAR | Trình độ tin học |
| 39 | ChungChiSuPhamGV | VARCHAR | Chứng chỉ sư phạm giảng viên |
| 40 | NgayVaoDang | VARCHAR | Ngày vào đảng |
| 41 | NgayVaoDangChinhThuc | VARCHAR | Ngày vào đảng chính thức |
| 42 | NgayNhapNgu | VARCHAR | Ngày nhập ngũ |
| 43 | NgayXuatNgu | VARCHAR | Ngày xuất ngũ |
| 44 | HangThuongBinh | VARCHAR | Thương binh hạng |
| 45 | HoGiaDinhChinhSach | VARCHAR | Gia đình chính sách |
| 46 | LaCongChuc | VARCHAR | Là công chức |
| 47 | LaVienChuc | VARCHAR | Là viên chức |
| 48 | CoDayMacLenin | VARCHAR | Có dạy môn Mác-Lênin |
| 49 | CoDaySuPham | VARCHAR | Có dạy môn sư phạm |
| 50 | SoGiayPhepLaoDong | VARCHAR | Số giấy phép lao động (GV người nước ngoài) |
| 51 | GiayPhepTuNgay | VARCHAR | Từ ngày (GV người nước ngoài) |
| 52 | GiayPhepDenNgay | VARCHAR | Đến ngày (GV người nước ngoài) |
| 53 | NganhThamGiaDTTX | VARCHAR | Ngành tham gia đào tạo từ xa |
| 54 | ThoiGianHoTroDTTX | VARCHAR | Thời gian tham gia, hỗ trợ chuyên trách về ĐTTX(ngày/tháng) |
| 55 | ThoiGianThamGiaDTTXTuan | VARCHAR | Thời gian tham gia ĐTTX/ tuần(số giờ trung bình) |
| 56 | ThamNienCongTac | VARCHAR | Thâm niên công tác (Giảng viên thỉnh giảng) |
| 57 | TenDoanhNghiepThinhGiang | VARCHAR | Tên doanh nghiệp (Giảng viên thỉnh giảng) |
| 58 | DiaChiHoTroDTTX | VARCHAR | Địa chỉ quản lý, hỗ trợ ĐTTX |
| 59 | KinhNghiemGiangDay | VARCHAR | Kinh nghiệm giảng dạy |
| 60 | DapUngThongTu03 | VARCHAR | Giảng viên đáp ứng điều 5 mục 5 thông tư số 03/2022/TT-BGDĐT |
| 61 | CoChoLamViecRieng | VARCHAR | Có chỗ làm việc riêng(>= 6m2) |
| 62 | TenNganhVanBang | VARCHAR | Tên ngành, chuyên môn ghi trên văn bằng |

---

## II. [V_DonViCongTac](../views/V_DonViCongTac.sql)

Hiển thị danh sách đơn vị công tác/ phòng ban của cán bộ/ giảng viên.

```sql
SELECT * FROM V_DonViCongTac;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | HoVaTen | VARCHAR | Họ và tên |
| 3 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 4 | MaPhongBan | VARCHAR | Mã phòng ban, đơn vị |
| 5 | ChucVuCongTac | VARCHAR | Chức vụ công tác |
| 6 | HinhThucBoNhiem | VARCHAR | Hình thức bổ nhiệm |
| 7 | SoQuyetDinh | VARCHAR | Số quyết định |
| 8 | NgayQuyetDinh | VARCHAR | Ngày quyết định |
| 9 | LaDonViChinh | VARCHAR | Là đơn vị chính |
| 10 | LaDonViGiangDay | VARCHAR | Là đơn vị giảng dạy |
| 11 | HieuLucTuNgay | VARCHAR | Hiệu lực từ ngày tháng năm |
| 12 | HieuLucDenNgay | VARCHAR | Hiệu lực đến ngày tháng năm |

---

## III. [V_GiaoVienQPAN](../views/V_GiaoVienQPAN.sql)

Hiển thị giáo viên QPAN.

```sql
SELECT * FROM V_GiaoVienQPAN;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | HoVaTen | VARCHAR | Họ và tên |
| 3 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 4 | NamBatDauBietPhai | INT | Năm bắt đầu biệt phái |
| 5 | SoNamBietPhai | INT | Số năm biệt phái |
| 6 | LoaiGVQuocPhong | VARCHAR | Loại giảng viên GDQPAN |
| 7 | DaoTaoGDQPAN | VARCHAR | Đào tạo GDQPAN |
| 8 | QuanHam | VARCHAR | Quân hàm |
| 9 | SoTruongCongTac | VARCHAR | Sở trường công tác |

---

## IV. [V_GiangVienNuocNgoai](../views/V_GiangVienNuocNgoai.sql)

Hiển thị giảng viên nước ngoài giảng dạy tại Việt Nam.

```sql
SELECT * FROM V_GiangVienNuocNgoai;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | HoVaTen | VARCHAR | Họ và tên |
| 3 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 4 | CoQuanChuQuanNuocNgoai | VARCHAR | Cơ quan chủ quản nước ngoài |
| 5 | NoiDungHoatDongTaiVN | VARCHAR | Nội dung hoạt động tại Việt Nam |

---

## V. [V_LinhVucNghienCuuCanBo](../views/V_LinhVucNghienCuuCanBo.sql)

Hiển thị lĩnh vực nghiên cứu của cán bộ/ giảng viên.

```sql
SELECT * FROM V_LinhVucNghienCuuCanBo;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | HoVaTen | VARCHAR | Họ và tên |
| 3 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 4 | LinhVucNghienCuu | VARCHAR | Lĩnh vực nghiên cứu |
| 5 | LaLinhVucChuyenSau | VARCHAR | Là lĩnh vực nghiên cứu chuyên sâu |
| 6 | SoNamNghienCuu | INT | Số năm nghiên cứu |

---

## VI. [V_QuaTrinhCongTac](../views/V_QuaTrinhCongTac.sql)

Hiển thị quá trình công tác của cán bộ/ giảng viên.

```sql
SELECT * FROM V_QuaTrinhCongTac;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | HoVaTen | VARCHAR | Họ và tên |
| 3 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 4 | TuThangNam | VARCHAR | Từ tháng năm |
| 5 | DenThangNam | VARCHAR | Đến tháng năm |
| 6 | ChucVuCongTac | VARCHAR | Chức vụ công tác |
| 7 | ChucDanhGiangVien | VARCHAR | Chức danh giảng viên |
| 8 | DonViCongTac | VARCHAR | Đơn vị công tác |

---

## VII. [V_NganhGiangDay](../views/V_NganhGiangDay.sql)

Hiển thị danh sách ngành giảng dạy của cán bộ/ giảng viên.

```sql
SELECT * FROM V_NganhGiangDay;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | HoVaTen | VARCHAR | Họ và tên |
| 3 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 4 | TrinhDoGiangDay | VARCHAR | Trình độ giảng dạy |
| 5 | MaNganhGiangDay | VARCHAR | Mã ngành giảng dạy |
| 6 | NganhGiangDay | VARCHAR | Tên ngành giảng dạy |
| 7 | LaNganhChinh | VARCHAR | Là ngành chính |
| 8 | DonViThinhGiang | VARCHAR | Đơn vị thỉnh giảng |

---

## VIII. [V_TrinhDoTiengDanToc](../views/V_TrinhDoTiengDanToc.sql)

Hiển thị trình độ tiếng dân tộc.

```sql
SELECT * FROM V_TrinhDoTiengDanToc;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | HoVaTen | VARCHAR | Họ và tên |
| 3 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 4 | TiengDanToc | VARCHAR | Tiếng dân tộc |
| 5 | KhungTrinhDo | VARCHAR | Khung trình độ |

---

## IX. [V_DonViThinhGiang](../views/V_DonViThinhGiang.sql)

Hiển thị danh sách đơn vị thỉnh giảng của cán bộ/ giảng viên.

```sql
SELECT * FROM V_DonViThinhGiang;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | HoVaTen | VARCHAR | Họ và tên |
| 3 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 4 | TenDonViThinhGiang | VARCHAR | Đơn vị thỉnh giảng |
| 5 | SoHopDongThinhGiang | VARCHAR | Số hợp đồng thỉnh giảng |
| 6 | ThoiGianBatDau | VARCHAR | Thời gian bắt đầu |
| 7 | ThoiGianKetThuc | VARCHAR | Thời gian kết thúc |
| 8 | ThamNienGiangDay | INT | Thâm niên giảng dạy (Số năm) |

---

## X. [V_PhuCap](../views/V_PhuCap.sql)

Hiển thị phụ cấp.

```sql
SELECT * FROM V_PhuCap;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | HoVaTen | VARCHAR | Họ và tên |
| 3 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 4 | PhuCapThuHutNghe | DECIMAL | Phụ cấp thu hút nghề |
| 5 | PhuCapThamNien | DECIMAL | Phụ cấp thâm niên |
| 6 | PhuCapUuDaiNghe | DECIMAL | Phụ cấp ưu đãi nghề |
| 7 | PhuCapChucVu | DECIMAL | Phụ cấp chức vụ |
| 8 | PhuCapDocHai | DECIMAL | Phụ cấp độc hại |
| 9 | PhuCapKhac | DECIMAL | Phụ cấp khác |
| 10 | BacLuong | VARCHAR | Bậc lương |
| 11 | PhanTramVuotKhung | DECIMAL | Phần trăm vượt khung |
| 12 | HeSoLuong | DECIMAL | Hệ số lương |
| 13 | NgayHuongLuong | VARCHAR | Ngày tháng năm hưởng lương |

---

## XI. [V_DienBienLuong](../views/V_DienBienLuong.sql)

Hiển thị diễn biến lương.

```sql
SELECT * FROM V_DienBienLuong;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | HoVaTen | VARCHAR | Họ và tên |
| 3 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 4 | TrinhDoDaoTao | VARCHAR | Trình độ đào tạo |
| 5 | NgayThangNam | VARCHAR | Ngày tháng năm |
| 6 | BacLuong | VARCHAR | Bậc lương |
| 7 | HeSoLuong | DECIMAL | Hệ số lương |

---

## XII. [V_QuaTrinhDaoTao](../views/V_QuaTrinhDaoTao.sql)

Hiển thị danh sách quá trình đào tạo của cán bộ/ giảng viên.

```sql
SELECT * FROM V_QuaTrinhDaoTao;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | HoVaTen | VARCHAR | Họ và tên |
| 3 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 4 | TrinhDoDaoTao | VARCHAR | Trình độ đào tạo |
| 5 | QuocGiaDaoTao | VARCHAR | Quốc gia đào tạo |
| 6 | CoSoDaoTao | VARCHAR | Cơ sở đào tạo |
| 7 | ThoiGianBatDau | VARCHAR | Thời gian bắt đầu |
| 8 | ThoiGianKetThuc | VARCHAR | Thời gian kết thúc |
| 9 | NganhDaoTao | VARCHAR | Ngành đào tạo |
| 10 | NamTotNghiep | INT | Năm tốt nghiệp |
| 11 | LoaiHinhDaoTao | VARCHAR | Loại hình đào tạo |

---

## XIII. [V_BoiDuongTapHuan](../views/V_BoiDuongTapHuan.sql)

Hiển thị danh sách khóa bồi dưỡng tập huấn tham gia của cán bộ/ giảng viên.

```sql
SELECT * FROM V_BoiDuongTapHuan;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | HoVaTen | VARCHAR | Họ và tên |
| 3 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 4 | TenKhoaBoiDuong | VARCHAR | Tên khóa bồi dưỡng tập huấn |
| 5 | DonViToChuc | VARCHAR | Đơn vị tổ chức |
| 6 | LoaiBoiDuong | VARCHAR | Loại bồi dưỡng |
| 7 | DiaDiemToChuc | VARCHAR | Địa điểm tổ chức |
| 8 | ThoiGianBatDau | VARCHAR | Thời gian bắt đầu |
| 9 | ThoiGianKetThuc | VARCHAR | Thời gian kết thúc |
| 10 | NguonKinhPhi | VARCHAR | Nguồn kinh phí |
| 11 | ChungChi | VARCHAR | Chứng chỉ |
| 12 | NgayCap | VARCHAR | Ngày cấp |

---

## XIV. [V_HuongDanHocVien](../views/V_HuongDanHocVien.sql)

Hiển thị danh sách cán bộ/ giảng viên hướng dẫn thành công SV/HV/NCS.

```sql
SELECT * FROM V_HuongDanHocVien;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | HoVaTen | VARCHAR | Họ và tên |
| 3 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 4 | CCCDNguoiHoc | VARCHAR | Số CCCD/Hộ chiếu của Người học |
| 5 | TrachNhiemHuongDan | VARCHAR | Trách nhiệm hướng dẫn |
| 6 | ThoiGianBatDau | VARCHAR | Thời gian bắt đầu |
| 7 | ThoiGianKetThuc | VARCHAR | Thời gian kết thúc |

---

## XV. [V_KhenThuongCanBo](../views/V_KhenThuongCanBo.sql)

Hiển thị danh hiệu thi đua, giải thưởng, khen thưởng cán bộ/ giảng viên.

```sql
SELECT * FROM V_KhenThuongCanBo;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | LoaiKhenThuong | VARCHAR | Loại danh hiệu thi đua, giải thưởng, khen thưởng |
| 3 | HoVaTen | VARCHAR | Họ và tên |
| 4 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 5 | ThiDuaGiaiThuong | VARCHAR | Danh hiệu thi đua, giải thưởng, khen thưởng |
| 6 | SoQDKhenThuong | VARCHAR | Số quyết định |
| 7 | PhuongThucKhenThuong | VARCHAR | Phương thức khen thưởng |
| 8 | NamKhenThuong | INT | Năm khen thưởng |
| 9 | CapKhenThuong | VARCHAR | Cấp khen thưởng |

---

## XVI. [V_KyLuatCanBo](../views/V_KyLuatCanBo.sql)

Hiển thị danh sách kỷ luật cán bộ/ giảng viên.

```sql
SELECT * FROM V_KyLuatCanBo;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | HoVaTen | VARCHAR | Họ và tên |
| 3 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 4 | LoaiKyLuat | VARCHAR | Loại kỷ luật |
| 5 | LyDo | VARCHAR | Lý do |
| 6 | CapQuyetDinh | VARCHAR | Cấp quyết định |
| 7 | NgayQuyetDinh | VARCHAR | Ngày tháng năm quyết định |
| 8 | SoQuyetDinh | VARCHAR | Số quyết định |
| 9 | NamBiKyLuat | INT | Năm bị kỷ luật |

---

## XVII. [V_DanhGiaXepLoai](../views/V_DanhGiaXepLoai.sql)

Hiển thị đánh giá xếp loại cán bộ, giảng viên.

```sql
SELECT * FROM V_DanhGiaXepLoai;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | HoVaTen | VARCHAR | Họ và tên |
| 3 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 4 | DanhGia | VARCHAR | Đánh giá |
| 5 | NamDanhGia | INT | Năm đánh giá |

---

## XVIII. [V_HopDongLaoDong](../views/V_HopDongLaoDong.sql)

Hiển thị danh sách hợp đồng.

```sql
SELECT * FROM V_HopDongLaoDong;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | HoVaTen | VARCHAR | Họ và tên |
| 3 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 4 | SoHopDong | VARCHAR | Số hợp đồng |
| 5 | LoaiHopDong | VARCHAR | Loại hợp đồng |
| 6 | SoQuyetDinh | VARCHAR | Số quyết định |
| 7 | NgayQuyetDinh | VARCHAR | Ngày quyết định |
| 8 | HieuLucTuNgay | VARCHAR | Có giá trị từ ngày tháng năm |
| 9 | HieuLucDenNgay | VARCHAR | Có giá trị đến ngày tháng năm |
| 10 | TinhTrangHopDong | VARCHAR | Tình trạng hợp đồng |
| 11 | LamViecToanThoiGian | VARCHAR | Làm việc toàn thời gian |

---

## XIX. [V_HopDongThinhGiang](../views/V_HopDongThinhGiang.sql)

Hiển thị danh sách hợp đồng thỉnh giảng.

```sql
SELECT * FROM V_HopDongThinhGiang;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | HoVaTen | VARCHAR | Họ và tên |
| 3 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 4 | MaHopDongThinhGiang | VARCHAR | Mã hợp đồng thỉnh giảng |
| 5 | SoSoLaoDong | VARCHAR | Số sổ lao động |
| 6 | NgayCapSoLaoDong | VARCHAR | Ngày cấp sổ lao động |
| 7 | NoiCapSoLaoDong | VARCHAR | Nơi cấp sổ lao động |
| 8 | HieuLucTuNgay | VARCHAR | Có giá trị từ ngày tháng năm |
| 9 | HieuLucDenNgay | VARCHAR | Có giá trị đến ngày tháng năm |
| 10 | TinhTrangHopDong | VARCHAR | Tình trạng hợp đồng |
| 11 | TyLeThoiGianGiangDay | DECIMAL | Tỷ lệ % thời gian giảng dạy |

---

## XX. [V_DoiTuongChinhSachCanBo](../views/V_DoiTuongChinhSachCanBo.sql)

Hiển thị đối tượng chính sách.

```sql
SELECT * FROM V_DoiTuongChinhSachCanBo;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | HoVaTen | VARCHAR | Họ và tên |
| 3 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 4 | DoiTuongChinhSach | VARCHAR | Đối tượng chính sách |
| 5 | TuNgay | VARCHAR | Từ ngày tháng năm |
| 6 | DenNgay | VARCHAR | Đến ngày tháng năm |

---

## XXI. [V_ChucDanhKhoaHocCanBo](../views/V_ChucDanhKhoaHocCanBo.sql)

Hiển thị chức danh khoa học của cán bộ giảng viên.

```sql
SELECT * FROM V_ChucDanhKhoaHocCanBo;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | HoVaTen | VARCHAR | Họ và tên |
| 3 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 4 | ChucDanhKhoaHoc | VARCHAR | Chức danh khoa học |
| 5 | ThamQuyenQuyetDinh | VARCHAR | Thẩm quyền quyết định |
| 6 | SoQuyetDinh | VARCHAR | Số quyết định |
| 7 | NgayQuyetDinh | VARCHAR | Ngày tháng năm quyết định |

---

## XXII. [V_NganhDungTenGiangDay](../views/V_NganhDungTenGiangDay.sql)

Hiển thị ngành đứng tên giảng dạy.

```sql
SELECT * FROM V_NganhDungTenGiangDay;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | HoVaTen | VARCHAR | Họ và tên |
| 3 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 4 | NganhDaoTao | VARCHAR | Ngành đào tạo |
| 5 | TrongSo | DECIMAL | Trọng số |

---
*Cập nhật lần cuối: 21/01/2026*
