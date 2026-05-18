# Tables PostgreSQL - Module Cán bộ

Tài liệu mô tả chi tiết 22 bảng PostgreSQL trong module Cán bộ.

> [!NOTE]
> Tất cả các bảng đều có khóa chính là `ID` (SERIAL) và các trường audit `CreatedAt`, `UpdatedAt`.

---

## Tổng quan Tables

| # | Bảng | Mô tả |
|---|------|-------|
| 1 | [CanBo](#i-canbo) | Danh sách đội ngũ |
| 2 | [DonViCongTac](#ii-donvicongtac) | Danh sách đơn vị công tác/ phòng ban của cán bộ/ giảng viên |
| 3 | [GiaoVienQPAN](#iii-giaovienqpan) | Giáo viên QPAN |
| 4 | [GiangVienNuocNgoai](#iv-giangviennuocngoai) | Giảng viên nước ngoài giảng dạy tại Việt Nam |
| 5 | [LinhVucNghienCuuCanBo](#v-linhvucnghiencuucanbo) | Lĩnh vực nghiên cứu của cán bộ/ giảng viên |
| 6 | [QuaTrinhCongTac](#vi-quatrinhcongtac) | Quá trình công tác của cán bộ/ giảng viên |
| 7 | [NganhGiangDay](#vii-nganhgiangday) | Danh sách ngành giảng dạy của cán bộ/ giảng viên |
| 8 | [TrinhDoTiengDanToc](#viii-trinhdotiengdantoc) | Trình độ tiếng dân tộc |
| 9 | [DonViThinhGiang](#ix-donvithinhgiang) | Danh sách đơn vị thỉnh giảng của cán bộ/ giảng viên |
| 10 | [PhuCap](#x-phucap) | Phụ cấp |
| 11 | [DienBienLuong](#xi-dienbienluong) | Diễn biến lương |
| 12 | [QuaTrinhDaoTao](#xii-quatrinhdaotao) | Danh sách quá trình đào tạo của cán bộ/ giảng viên |
| 13 | [BoiDuongTapHuan](#xiii-boiduongtaphuan) | Danh sách khóa bồi dưỡng tập huấn tham gia của cán bộ/ giảng viên |
| 14 | [HuongDanHocVien](#xiv-huongdanhocvien) | Danh sách cán bộ/ giảng viên hướng dẫn thành công SV/HV/NCS |
| 15 | [KhenThuongCanBo](#xv-khenthuongcanbo) | Danh hiệu thi đua, giải thưởng, khen thưởng cán bộ/ giảng viên |
| 16 | [KyLuatCanBo](#xvi-kyluatcanbo) | Danh sách kỷ luật cán bộ/ giảng viên |
| 17 | [DanhGiaXepLoai](#xvii-danhgiaxeploai) | Đánh giá xếp loại cán bộ, giảng viên |
| 18 | [HopDongLaoDong](#xviii-hopdonglaodong) | Danh sách hợp đồng |
| 19 | [HopDongThinhGiang](#xix-hopdongthinhgiang) | Danh sách hợp đồng thỉnh giảng |
| 20 | [DoiTuongChinhSachCanBo](#xx-doituongchinhsachcanbo) | Đối tượng chính sách |
| 21 | [ChucDanhKhoaHocCanBo](#xxi-chucdanhkhoahoccanbo) | Chức danh khoa học của cán bộ giảng viên |
| 22 | [NganhDungTenGiangDay](#xxii-nganhdungtengiangday) | Ngành đứng tên giảng dạy |

---

## I. [CanBo](../tables/CanBo.sql)

Danh sách đội ngũ.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | Ho | VARCHAR(100) | NOT NULL | | Họ |
| 3 | Ten | VARCHAR(50) | NOT NULL | | Tên |
| 4 | NgaySinh | DATE | NOT NULL | | Ngày sinh |
| 5 | SoCCCD | VARCHAR(20) | NOT NULL, UNIQUE | | Số CCCD/Hộ chiếu |
| 6 | MaCanBo | VARCHAR(50) | UNIQUE | | Mã cán bộ |
| 7 | MaGioiTinh | VARCHAR(2) | NOT NULL | [`DM_GioiTinh(Ma)`](../../danh_muc/tables/DM_GioiTinh.sql) | Mã giới tính |
| 8 | Email | VARCHAR(100) | UNIQUE | | Email |
| 9 | DienThoai | VARCHAR(20) | | | Điện thoại |
| 10 | SoSoBaoHiem | VARCHAR(50) | | | Số sổ bảo hiểm xã hội |
| 11 | MaQuocTich | VARCHAR(10) | NOT NULL | [`DM_QuocTich(Ma)`](../../danh_muc/tables/DM_QuocTich.sql) | Mã quốc tịch |
| 12 | MaDanToc | INT | NOT NULL | [`DM_DanToc(Ma)`](../../danh_muc/tables/DM_DanToc.sql) | Mã dân tộc |
| 13 | MaTonGiao | VARCHAR(2) | | [`DM_TonGiao(Ma)`](../../danh_muc/tables/DM_TonGiao.sql) | Mã tôn giáo |
| 14 | MaTinhCuTru | INT | | [`DM_TinhThanhPho(ID)`](../../danh_muc/tables/DM_TinhThanhPho.sql) | Mã tỉnh/ thành phố nơi cư trú |
| 15 | MaXaPhuongCuTru | INT | | [`DM_XaPhuong(ID)`](../../danh_muc/tables/DM_XaPhuong.sql) | Mã xã/ phường nơi cư trú |
| 16 | MaChucVu | VARCHAR(10) | NOT NULL | [`DM_ChucVu(Ma)`](../../danh_muc/tables/DM_ChucVu.sql) | Mã chức vụ công tác |
| 17 | MaChucDanhKhoaHoc | INT | | [`DM_ChucDanhKhoaHoc(Ma)`](../../danh_muc/tables/DM_ChucDanhKhoaHoc.sql) | Mã chức danh khoa học |
| 18 | MaChucDanhNgheNghiep | INT | NOT NULL | [`DM_ChucDanhNgheNghiep(Ma)`](../../danh_muc/tables/DM_ChucDanhNgheNghiep.sql) | Mã chức danh nghề nghiệp |
| 19 | MaChucDanhGiangVien | INT | | [`DM_ChucDanhGiangVien(Ma)`](../../danh_muc/tables/DM_ChucDanhGiangVien.sql) | Mã chức danh giảng viên |
| 20 | MaChucDanhNghienCuuKH | VARCHAR(10) | | [`DM_ChucDanhNghienCuuKhoaHoc(Ma)`](../../danh_muc/tables/DM_ChucDanhNghienCuuKhoaHoc.sql) | Mã chức danh nghiên cứu khoa học |
| 21 | MaNgach | VARCHAR(20) | | [`DM_Ngach(Ma)`](../../danh_muc/tables/DM_Ngach.sql) | Mã ngạch/hạng công chức, viên chức |
| 22 | MaTrinhDoDaoTao | INT | NOT NULL | [`DM_TrinhDoDaoTao(Ma)`](../../danh_muc/tables/DM_TrinhDoDaoTao.sql) | Mã trình độ đào tạo (cao nhất) |
| 23 | MaChuyenMonDaoTao | VARCHAR(20) | | [`DM_NganhDaoTao(Ma)`](../../danh_muc/tables/DM_NganhDaoTao.sql) | Mã chuyên môn đào tạo |
| 24 | TenNganhVanBang | VARCHAR(500) | NOT NULL | | Tên ngành, chuyên môn ghi trên văn bằng |
| 25 | BacSiChuyenKhoaI | BOOLEAN | DEFAULT FALSE | | Bác sĩ/ Dược sĩ chuyên khoa I |
| 26 | BacSiChuyenKhoaII | BOOLEAN | DEFAULT FALSE | | Bác sĩ/ Dược sĩ chuyên khoa II |
| 27 | MaNgoaiNgu | VARCHAR(10) | | [`DM_NgoaiNgu(Ma)`](../../danh_muc/tables/DM_NgoaiNgu.sql) | Mã ngoại ngữ |
| 28 | MaKhungNangLucNN | INT | | [`DM_KhungNangLucNgoaiNgu(Ma)`](../../danh_muc/tables/DM_KhungNangLucNgoaiNgu.sql) | Mã khung năng lực ngoại ngữ |
| 29 | MaTrinhDoLLCT | VARCHAR(10) | | [`DM_TrinhDoLyLuanChinhTri(Ma)`](../../danh_muc/tables/DM_TrinhDoLyLuanChinhTri.sql) | Mã trình độ lý luận chính trị |
| 30 | MaTrinhDoQLNN | VARCHAR(10) | | [`DM_TrinhDoQuanLyNhaNuoc(Ma)`](../../danh_muc/tables/DM_TrinhDoQuanLyNhaNuoc.sql) | Mã trình độ quản lý nhà nước |
| 31 | MaTrinhDoTinHoc | VARCHAR(10) | | [`DM_TrinhDoTinHoc(Ma)`](../../danh_muc/tables/DM_TrinhDoTinHoc.sql) | Mã trình độ tin học |
| 32 | ChungChiSuPhamGV | BOOLEAN | DEFAULT FALSE | | Chứng chỉ sư phạm giảng viên |
| 33 | MaTrangThaiCanBo | INT | NOT NULL | [`DM_TrangThaiCanBo(Ma)`](../../danh_muc/tables/DM_TrangThaiCanBo.sql) | Mã trạng thái làm việc |
| 34 | NgayChuyenTrangThai | DATE | | | Ngày chuyển trạng thái |
| 35 | SoQDTrangThai | VARCHAR(100) | | | Số quyết định(Nghỉ hưu/Nghỉ việc/Chuyển đến...) |
| 36 | NgayQDTrangThai | DATE | | | Ngày quyết định(Nghỉ hưu/Nghỉ việc/Chuyển đến...) |
| 37 | HinhThucChuyenDen | VARCHAR(200) | | | Hình thức chuyển đến |
| 38 | NgayKetThucTamNghi | DATE | | | Ngày kết thúc tạm nghỉ |
| 39 | NgayTuyenDung | DATE | NOT NULL | | Ngày tuyển dụng |
| 40 | CoQuanCongTac | VARCHAR(500) | | | Cơ quan công tác |
| 41 | NgayVaoDang | DATE | | | Ngày vào đảng |
| 42 | NgayVaoDangChinhThuc | DATE | | | Ngày vào đảng chính thức |
| 43 | NgayNhapNgu | DATE | | | Ngày nhập ngũ |
| 44 | NgayXuatNgu | DATE | | | Ngày xuất ngũ |
| 45 | MaHangThuongBinh | INT | | [`DM_HangThuongBinh(Ma)`](../../danh_muc/tables/DM_HangThuongBinh.sql) | Mã thương binh hạng |
| 46 | MaHoGiaDinhChinhSach | INT | | [`DM_HoGiaDinhChinhSach(Ma)`](../../danh_muc/tables/DM_HoGiaDinhChinhSach.sql) | Mã gia đình chính sách |
| 47 | LaCongChuc | BOOLEAN | DEFAULT FALSE | | Là công chức |
| 48 | LaVienChuc | BOOLEAN | DEFAULT FALSE | | Là viên chức |
| 49 | CoDayMacLenin | BOOLEAN | DEFAULT FALSE | | Có dạy môn Mác-Lenin |
| 50 | CoDaySuPham | BOOLEAN | DEFAULT FALSE | | Có dạy môn sư phạm |
| 51 | SoGiayPhepLaoDong | VARCHAR(100) | | | Số giấy phép lao động (GV người nước ngoài) |
| 52 | GiayPhepTuNgay | DATE | | | Từ ngày (GV người nước ngoài) |
| 53 | GiayPhepDenNgay | DATE | | | Đến ngày (GV người nước ngoài) |
| 54 | NganhThamGiaDTTX | VARCHAR(200) | | | Ngành tham gia đào tạo từ xa |
| 55 | ThoiGianHoTroDTTX | VARCHAR(50) | | | Thời gian tham gia, hỗ trợ chuyên trách về ĐTTX(ngày/tháng) |
| 56 | ThoiGianThamGiaDTTXTuan | VARCHAR(50) | | |Thời gian tham gia ĐTTX/ tuần(số giờ trung bình) |
| 57 | DiaChiHoTroDTTX | VARCHAR(500) | | | Địa chỉ quản lý, hỗ trợ ĐTTX |
| 58 | ThamNienCongTac | VARCHAR(50) | | | Thâm niên công tác (Giảng viên thỉnh giảng) |
| 59 | TenDoanhNghiepThinhGiang | VARCHAR(500) | | | Tên doanh nghiệp (Giảng viên thỉnh giảng) |
| 60 | KinhNghiemGiangDay | VARCHAR(500) | | | Kinh nghiệm giảng dạy |
| 61 | DapUngThongTu03 | BOOLEAN | DEFAULT FALSE | | Giảng viên đáp ứng điều 5 mục 5 thông tư số 03/2022/TT-BGDĐT |
| 62 | CoChoLamViecRieng | BOOLEAN | DEFAULT FALSE | | Có chỗ làm việc riêng(>= 6m2) |

### Indexes

- `IX_CanBo_Ho`
- `IX_CanBo_Ten`
- `IX_CanBo_NgaySinh`
- `IX_CanBo_MaGioiTinh`
- `IX_CanBo_MaDanToc`
- `IX_CanBo_MaChucVu`
- `IX_CanBo_MaTrangThaiCanBo`
- `IX_CanBo_NgayTuyenDung`

---

## II. [DonViCongTac](../tables/DonViCongTac.sql)

Danh sách đơn vị công tác/ phòng ban của cán bộ/ giảng viên.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | CanBoID | INT | NOT NULL | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | MaPhongBan | VARCHAR(50) | NOT NULL | | Mã phòng ban, đơn vị |
| 4 | MaChucVu | VARCHAR(10) | NOT NULL | [`DM_ChucVu(Ma)`](../../danh_muc/tables/DM_ChucVu.sql) | Mã chức vụ công tác |
| 5 | MaHinhThucBoNhiem | INT | | [`DM_HinhThucBoNhiem(Ma)`](../../danh_muc/tables/DM_HinhThucBoNhiem.sql) | Mã hình thức bổ nhiệm |
| 6 | SoQuyetDinh | VARCHAR(100) | | | Số quyết định |
| 7 | NgayQuyetDinh | DATE | | | Ngày quyết định |
| 8 | LaDonViChinh | BOOLEAN | DEFAULT FALSE | | Là đơn vị chính |
| 9 | LaDonViGiangDay | BOOLEAN | DEFAULT FALSE | | Là đơn vị giảng dạy |
| 10 | HieuLucTuNgay | DATE | | | Hiệu lực từ ngày tháng năm |
| 11 | HieuLucDenNgay | DATE | | | Hiệu lực đến ngày tháng năm |

### Indexes

- `IX_DVCT_CanBoID`
- `IX_DVCT_MaPhongBan`
- `IX_DVCT_LaDonViChinh`

---

## III. [GiaoVienQPAN](../tables/GiaoVienQPAN.sql)

Giáo viên QPAN.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | CanBoID | INT | NOT NULL, UNIQUE | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | NamBatDauBietPhai | INT | NOT NULL | | Năm bắt đầu biệt phái |
| 4 | SoNamBietPhai | INT | | | Số năm biệt phái |
| 5 | MaLoaiGVQuocPhong | INT | NOT NULL | [`DM_LoaiGiangVienQuocPhong(Ma)`](../../danh_muc/tables/DM_LoaiGiangVienQuocPhong.sql) | Mã loại giảng viên GDQPAN |
| 6 | MaDaoTaoGDQPAN | INT | | [`DM_DaoTaoGDQPAN(Ma)`](../../danh_muc/tables/DM_DaoTaoGDQPAN.sql) | Mã đào tạo GDQPAN |
| 7 | MaQuanHam | VARCHAR(10) | | [`DM_QuanHam(Ma)`](../../danh_muc/tables/DM_QuanHam.sql) | Mã quân hàm |
| 8 | SoTruongCongTac | VARCHAR(500) | | | Sở trường công tác |

### Indexes

- `IX_GVQPAN_CanBoID`
- `IX_GVQPAN_MaLoaiGV`

---

## IV. [GiangVienNuocNgoai](../tables/GiangVienNuocNgoai.sql)

Giảng viên nước ngoài giảng dạy tại Việt Nam.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | CanBoID | INT | NOT NULL, UNIQUE | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | CoQuanChuQuanNuocNgoai | VARCHAR(500) | | | Cơ quan chủ quản nước ngoài |
| 4 | MaNoiDungHoatDongTaiVN | INT | NOT NULL | [`DM_NoiDungHoatDongTaiVN(Ma)`](../../danh_muc/tables/DM_NoiDungHoatDongTaiVN.sql) | Mã nội dung hoạt động tại Việt Nam |

### Indexes

- `IX_GVNN_CanBoID`
- `IX_GVNN_MaNoiDungHD`

---

## V. [LinhVucNghienCuuCanBo](../tables/LinhVucNghienCuuCanBo.sql)

Lĩnh vực nghiên cứu của cán bộ/ giảng viên.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | CanBoID | INT | NOT NULL | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | MaLinhVucNghienCuu | INT | NOT NULL | [`DM_LinhVucNghienCuu(Ma)`](../../danh_muc/tables/DM_LinhVucNghienCuu.sql) | Mã lĩnh vực nghiên cứu |
| 4 | LaLinhVucChuyenSau | BOOLEAN | DEFAULT FALSE | | Là lĩnh vực nghiên cứu chuyên sâu |
| 5 | SoNamNghienCuu | INT | | | Số năm nghiên cứu |

### Indexes

- `IX_LVNC_CanBoID`
- `IX_LVNC_MaLinhVuc`
- `IX_LVNC_LaChuyenSau`

---

## VI. [QuaTrinhCongTac](../tables/QuaTrinhCongTac.sql)

Quá trình công tác của cán bộ/ giảng viên.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | CanBoID | INT | NOT NULL | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | TuThangNam | DATE | NOT NULL | | Từ tháng năm |
| 4 | DenThangNam | DATE | NOT NULL | | Đến tháng năm |
| 5 | MaChucVu | VARCHAR(10) | NOT NULL | [`DM_ChucVu(Ma)`](../../danh_muc/tables/DM_ChucVu.sql) | Mã chức vụ công tác |
| 6 | MaChucDanhGiangVien | INT | | [`DM_ChucDanhGiangVien(Ma)`](../../danh_muc/tables/DM_ChucDanhGiangVien.sql) | Mã chức danh giảng viên |
| 7 | DonViCongTac | VARCHAR(500) | | | Đơn vị công tác |

### Indexes

- `IX_QTCT_CanBoID`
- `IX_QTCT_TuThangNam`
- `IX_QTCT_MaChucVu`

---

## VII. [NganhGiangDay](../tables/NganhGiangDay.sql)

Danh sách ngành giảng dạy của cán bộ/ giảng viên.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | CanBoID | INT | NOT NULL | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | MaTrinhDoGiangDay | INT | NOT NULL | [`DM_TrinhDoDaoTao(Ma)`](../../danh_muc/tables/DM_TrinhDoDaoTao.sql) | Mã trình độ giảng dạy |
| 4 | MaNganhGiangDay | VARCHAR(20) | NOT NULL | [`DM_NganhDaoTao(Ma)`](../../danh_muc/tables/DM_NganhDaoTao.sql) | Mã ngành giảng dạy |
| 5 | LaNganhChinh | BOOLEAN | DEFAULT FALSE | | Là ngành chính |
| 6 | DonViThinhGiang | VARCHAR(500) | | | Đơn vị thỉnh giảng |

### Indexes

- `IX_NGD_CanBoID`
- `IX_NGD_MaNganhGD`
- `IX_NGD_LaNganhChinh`

---

## VIII. [TrinhDoTiengDanToc](../tables/TrinhDoTiengDanToc.sql)

Trình độ tiếng dân tộc.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | CanBoID | INT | NOT NULL | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | MaTiengDanToc | INT | NOT NULL | [`DM_TiengDanToc(Ma)`](../../danh_muc/tables/DM_TiengDanToc.sql) | Mã tiếng dân tộc |
| 4 | MaKhungTrinhDo | INT | | [`DM_KhungNangLucNgoaiNgu(Ma)`](../../danh_muc/tables/DM_KhungNangLucNgoaiNgu.sql) | Mã khung trình độ |

### Indexes

- `IX_TDTDT_CanBoID`
- `IX_TDTDT_MaTiengDT`

---

## IX. [DonViThinhGiang](../tables/DonViThinhGiang.sql)

Danh sách đơn vị thỉnh giảng của cán bộ/ giảng viên.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | CanBoID | INT | NOT NULL | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | TenDonViThinhGiang | VARCHAR(500) | | | Đơn vị thỉnh giảng |
| 4 | SoHopDongThinhGiang | VARCHAR(100) | | | Số hợp đồng thỉnh giảng |
| 5 | ThoiGianBatDau | DATE | NOT NULL | | Thời gian bắt đầu |
| 6 | ThoiGianKetThuc | DATE | NOT NULL | | Thời gian kết thúc |
| 7 | ThamNienGiangDay | INT | NOT NULL | | Thâm niên giảng dạy (Số năm) |

### Indexes

- `IX_DVTG_CanBoID`
- `IX_DVTG_ThoiGianBD`

---

## X. [PhuCap](../tables/PhuCap.sql)

Phụ cấp.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | CanBoID | INT | NOT NULL, UNIQUE | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | PhuCapThuHutNghe | DECIMAL(5,2) | | | Phụ cấp thu hút nghề |
| 4 | PhuCapThamNien | DECIMAL(5,2) | | | Phụ cấp thâm niên |
| 5 | PhuCapUuDaiNghe | DECIMAL(5,2) | | | Phụ cấp ưu đãi nghề |
| 6 | PhuCapChucVu | DECIMAL(5,2) | | | Phụ cấp chức vụ |
| 7 | PhuCapDocHai | DECIMAL(5,2) | | | Phụ cấp độc hại |
| 8 | PhuCapKhac | DECIMAL(5,2) | | | Phụ cấp khác |
| 9 | MaBacLuong | INT | NOT NULL | [`DM_BacLuong(Ma)`](../../danh_muc/tables/DM_BacLuong.sql) | Mã bậc lương |
| 10 | PhanTramVuotKhung | DECIMAL(5,2) | | | Phần trăm vượt khung |
| 11 | MaHeSoLuong | INT | | [`DM_HeSoLuong(Ma)`](../../danh_muc/tables/DM_HeSoLuong.sql) | Mã hệ số lương |
| 12 | NgayHuongLuong | DATE | NOT NULL | | Ngày tháng năm hưởng lương |

### Indexes

- `IX_PC_CanBoID`
- `IX_PC_NgayHuongLuong`

---

## XI. [DienBienLuong](../tables/DienBienLuong.sql)

Diễn biến lương.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | CanBoID | INT | NOT NULL | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | MaTrinhDoDaoTao | INT | NOT NULL | [`DM_TrinhDoDaoTao(Ma)`](../../danh_muc/tables/DM_TrinhDoDaoTao.sql) | Mã trình độ đào tạo |
| 4 | NgayThangNam | DATE | | | Ngày tháng năm |
| 5 | MaBacLuong | INT | | [`DM_BacLuong(Ma)`](../../danh_muc/tables/DM_BacLuong.sql) | Mã bậc lương |
| 6 | MaHeSoLuong | INT | | [`DM_HeSoLuong(Ma)`](../../danh_muc/tables/DM_HeSoLuong.sql) | Mã hệ số lương |

### Indexes

- `IX_DBL_CanBoID`
- `IX_DBL_NgayThangNam`

---

## XII. [QuaTrinhDaoTao](../tables/QuaTrinhDaoTao.sql)

Danh sách quá trình đào tạo của cán bộ/ giảng viên.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | CanBoID | INT | NOT NULL | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | MaTrinhDoDaoTao | INT | NOT NULL | [`DM_TrinhDoDaoTao(Ma)`](../../danh_muc/tables/DM_TrinhDoDaoTao.sql) | Mã trình độ đào tạo |
| 4 | MaQuocGiaDaoTao | VARCHAR(10) | | [`DM_QuocTich(Ma)`](../../danh_muc/tables/DM_QuocTich.sql) | Mã quốc gia đào tạo |
| 5 | CoSoDaoTao | VARCHAR(500) | NOT NULL | | Cơ sở đào tạo |
| 6 | ThoiGianBatDau | DATE | NOT NULL | | Thời gian bắt đầu |
| 7 | ThoiGianKetThuc | DATE | | | Thời gian kết thúc |
| 8 | NamTotNghiep | INT | | | Năm tốt nghiệp |
| 9 | MaNganhDaoTao | VARCHAR(20) | | [`DM_NganhDaoTao(Ma)`](../../danh_muc/tables/DM_NganhDaoTao.sql) | Mã ngành đào tạo |
| 10 | MaLoaiHinhDaoTao | INT | | [`DM_LoaiHinhDaoTao(Ma)`](../../danh_muc/tables/DM_LoaiHinhDaoTao.sql) | Mã loại hình đào tạo |

### Indexes

- `IX_QTDT_CanBoID`
- `IX_QTDT_MaTrinhDo`
- `IX_QTDT_NamTotNghiep`

---

## XIII. [BoiDuongTapHuan](../tables/BoiDuongTapHuan.sql)

Danh sách khóa bồi dưỡng tập huấn tham gia của cán bộ/ giảng viên.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | CanBoID | INT | NOT NULL | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | TenKhoaBoiDuong | VARCHAR(500) | NOT NULL | | Tên khóa bồi dưỡng tập huấn |
| 4 | DonViToChuc | VARCHAR(500) | | | Đơn vị tổ chức |
| 5 | MaLoaiBoiDuong | VARCHAR(10) | NOT NULL | [`DM_LoaiBoiDuong(Ma)`](../../danh_muc/tables/DM_LoaiBoiDuong.sql) | Mã loại bồi dưỡng |
| 6 | DiaDiemToChuc | VARCHAR(500) | | | Địa điểm tổ chức |
| 7 | ThoiGianBatDau | DATE | | | Thời gian bắt đầu |
| 8 | ThoiGianKetThuc | DATE | | | Thời gian kết thúc |
| 9 | MaNguonKinhPhi | INT | | [`DM_NguonKinhPhi(Ma)`](../../danh_muc/tables/DM_NguonKinhPhi.sql) | Mã nguồn kinh phí |
| 10 | ChungChi | VARCHAR(500) | | | Chứng chỉ |
| 11 | NgayCap | DATE | | | Ngày cấp |

### Indexes

- `IX_BDTH_CanBoID`
- `IX_BDTH_MaLoaiBD`
- `IX_BDTH_ThoiGianBD`

---

## XIV. [HuongDanHocVien](../tables/HuongDanHocVien.sql)

Danh sách cán bộ/ giảng viên hướng dẫn thành công SV/HV/NCS.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | CanBoID | INT | NOT NULL | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | CCCDNguoiHoc | VARCHAR(20) | NOT NULL | | Số CCCD/Hộ chiếu của Người học |
| 4 | TrachNhiemHuongDan | VARCHAR(500) | NOT NULL | | Trách nhiệm hướng dẫn |
| 5 | ThoiGianBatDau | DATE | NOT NULL | | Thời gian bắt đầu |
| 6 | ThoiGianKetThuc | DATE | NOT NULL | | Thời gian kết thúc |

### Indexes

- `IX_HDHV_CanBoID`
- `IX_HDHV_CCCDNguoiHoc`
- `IX_HDHV_ThoiGianBD`

---

## XV. [KhenThuongCanBo](../tables/KhenThuongCanBo.sql)

Danh hiệu thi đua, giải thưởng, khen thưởng cán bộ/ giảng viên.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | CanBoID | INT | NOT NULL | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | MaLoaiThiDuaGiaiThuong | INT | NOT NULL | [`DM_LoaiThiDuaGiaiThuong(Ma)`](../../danh_muc/tables/DM_LoaiThiDuaGiaiThuong.sql) | Mã loại danh hiệu thi đua, giải thưởng, khen thưởng |
| 4 | MaThiDuaGiaiThuong | INT | NOT NULL | [`DM_ThiDuaGiaiThuongKhenThuong(ID)`](../../danh_muc/tables/DM_ThiDuaGiaiThuongKhenThuong.sql) | Mã danh hiệu thi đua, giải thưởng, khen thưởng |
| 5 | SoQDKhenThuong | VARCHAR(100) | NOT NULL | | Số quyết định |
| 6 | MaPhuongThucKhenThuong | INT | NOT NULL | [`DM_PhuongThucKhenThuong(Ma)`](../../danh_muc/tables/DM_PhuongThucKhenThuong.sql) | Mã phương thức khen thưởng |
| 7 | NamKhenThuong | INT | NOT NULL | | Năm khen thưởng |
| 8 | MaCapKhenThuong | INT | NOT NULL | [`DM_CapKhenThuong(Ma)`](../../danh_muc/tables/DM_CapKhenThuong.sql) | Mã cấp khen thưởng |

### Indexes

- `IX_KTCB_CanBoID`
- `IX_KTCB_NamKhenThuong`
- `IX_KTCB_MaLoaiThiDuaGT`
- `IX_KTCB_MaCapKhenThuong`

---

## XVI. [KyLuatCanBo](../tables/KyLuatCanBo.sql)

Danh sách kỷ luật cán bộ/ giảng viên.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | CanBoID | INT | NOT NULL | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | MaLoaiKyLuat | INT | NOT NULL | [`DM_LoaiKyLuatCanBo(Ma)`](../../danh_muc/tables/DM_LoaiKyLuatCanBo.sql) | Mã loại kỷ luật |
| 4 | LyDo | VARCHAR(1000) | | | Lý do |
| 5 | MaCapQuyetDinh | INT | NOT NULL | [`DM_CapKhenThuong(Ma)`](../../danh_muc/tables/DM_CapKhenThuong.sql) | Mã cấp quyết định |
| 6 | NgayQuyetDinh | DATE | NOT NULL | | Ngày tháng năm quyết định |
| 7 | SoQuyetDinh | VARCHAR(100) | NOT NULL | | Số quyết định |
| 8 | NamBiKyLuat | INT | NOT NULL | | Năm bị kỷ luật |

### Indexes

- `IX_KLCB_CanBoID`
- `IX_KLCB_NamBiKyLuat`
- `IX_KLCB_MaLoaiKL`

---

## XVII. [DanhGiaXepLoai](../tables/DanhGiaXepLoai.sql)

Đánh giá xếp loại cán bộ, giảng viên.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | CanBoID | INT | NOT NULL, UNIQUE (với NamDanhGia) | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | MaDanhGia | VARCHAR(10) | NOT NULL | [`DM_DanhGiaCongChucVienChuc(Ma)`](../../danh_muc/tables/DM_DanhGiaCongChucVienChuc.sql) | Mã đánh giá |
| 4 | NamDanhGia | INT | NOT NULL, UNIQUE (với CanBoID) | | Năm đánh giá |

### Indexes

- `IX_DGXL_CanBoID`
- `IX_DGXL_NamDanhGia`
- `IX_DGXL_MaDanhGia`

---

## XVIII. [HopDongLaoDong](../tables/HopDongLaoDong.sql)

Danh sách hợp đồng.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | CanBoID | INT | NOT NULL | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | SoHopDong | VARCHAR(100) | NOT NULL | | Số hợp đồng |
| 4 | MaLoaiHopDong | VARCHAR(10) | NOT NULL | [`DM_LoaiHopDong(Ma)`](../../danh_muc/tables/DM_LoaiHopDong.sql) | Mã loại hợp đồng |
| 5 | SoQuyetDinh | VARCHAR(100) | NOT NULL | | Số quyết định |
| 6 | NgayQuyetDinh | DATE | NOT NULL | | Ngày quyết định |
| 7 | HieuLucTuNgay | DATE | NOT NULL | | Có giá trị từ ngày tháng năm |
| 8 | HieuLucDenNgay | DATE | | | Có giá trị đến ngày tháng năm |
| 9 | MaTinhTrangHopDong | INT | NOT NULL | [`DM_TinhTrangHopDong(Ma)`](../../danh_muc/tables/DM_TinhTrangHopDong.sql) | Mã tình trạng hợp đồng |
| 10 | LamViecToanThoiGian | BOOLEAN | DEFAULT TRUE | | Làm việc toàn thời gian |

### Indexes

- `IX_HDLD_CanBoID`
- `IX_HDLD_SoHopDong`
- `IX_HDLD_MaTinhTrang`
- `IX_HDLD_HieuLucTuNgay`

---

## XIX. [HopDongThinhGiang](../tables/HopDongThinhGiang.sql)

Danh sách hợp đồng thỉnh giảng.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | CanBoID | INT | NOT NULL | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | MaHopDongThinhGiang | VARCHAR(100) | NOT NULL | | Mã hợp đồng thỉnh giảng |
| 4 | SoSoLaoDong | VARCHAR(100) | | | Số sổ lao động |
| 5 | NgayCapSoLaoDong | DATE | | | Ngày cấp sổ lao động |
| 6 | NoiCapSoLaoDong | VARCHAR(500) | | | Nơi cấp sổ lao động |
| 7 | HieuLucTuNgay | DATE | NOT NULL | | Có giá trị từ ngày tháng năm |
| 8 | HieuLucDenNgay | DATE | | | Có giá trị đến ngày tháng năm |
| 9 | MaTinhTrangHopDong | INT | NOT NULL | [`DM_TinhTrangHopDong(Ma)`](../../danh_muc/tables/DM_TinhTrangHopDong.sql) | Mã tình trạng hợp đồng |
| 10 | TyLeThoiGianGiangDay | DECIMAL(5,2) | | | Tỷ lệ % thời gian giảng dạy |

### Indexes

- `IX_HDTG_CanBoID`
- `IX_HDTG_MaHopDong`
- `IX_HDTG_MaTinhTrang`

---

## XX. [DoiTuongChinhSachCanBo](../tables/DoiTuongChinhSachCanBo.sql)

Đối tượng chính sách.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | CanBoID | INT | NOT NULL | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | MaDoiTuongChinhSach | INT | NOT NULL | [`DM_DoiTuongChinhSach(Ma)`](../../danh_muc/tables/DM_DoiTuongChinhSach.sql) | Mã đối tượng chính sách |
| 4 | TuNgay | DATE | NOT NULL | | Từ ngày tháng năm |
| 5 | DenNgay | DATE | | | Đến ngày tháng năm |

### Indexes

- `IX_DTCSCB_CanBoID`
- `IX_DTCSCB_MaDoiTuong`
- `IX_DTCSCB_TuNgay`

---

## XXI. [ChucDanhKhoaHocCanBo](../tables/ChucDanhKhoaHocCanBo.sql)

Chức danh khoa học của cán bộ giảng viên.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | CanBoID | INT | NOT NULL | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | MaChucDanhKhoaHoc | INT | NOT NULL | [`DM_ChucDanhKhoaHoc(Ma)`](../../danh_muc/tables/DM_ChucDanhKhoaHoc.sql) | Mã chức danh khoa học |
| 4 | MaThamQuyenQuyetDinh | INT | NOT NULL | [`DM_LoaiQuyetDinh(Ma)`](../../danh_muc/tables/DM_LoaiQuyetDinh.sql) | Mã thẩm quyền quyết định |
| 5 | SoQuyetDinh | VARCHAR(100) | NOT NULL | | Số quyết định |
| 6 | NgayQuyetDinh | DATE | | | Ngày tháng năm quyết định |

### Indexes

- `IX_CDKHCB_CanBoID`
- `IX_CDKHCB_MaChucDanh`
- `IX_CDKHCB_NgayQD`

---

## XXII. [NganhDungTenGiangDay](../tables/NganhDungTenGiangDay.sql)

Ngành đứng tên giảng dạy.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | CanBoID | INT | NOT NULL | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | MaNganhDaoTao | VARCHAR(20) | NOT NULL | [`DM_NganhDaoTao(Ma)`](../../danh_muc/tables/DM_NganhDaoTao.sql) | Mã ngành đào tạo |
| 4 | TrongSo | DECIMAL(5,2) | NOT NULL, CHECK (0 < TrongSo <= 100) | | Trọng số |

### Indexes

- `IX_NDTGD_CanBoID`
- `IX_NDTGD_MaNganh`

---
*Cập nhật lần cuối: 17/01/2026*
