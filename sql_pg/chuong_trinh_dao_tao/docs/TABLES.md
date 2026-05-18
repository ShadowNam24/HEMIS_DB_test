# Tables PostgreSQL - Module Chương trình đào tạo

Tài liệu mô tả chi tiết 6 bảng PostgreSQL trong module Chương trình đào tạo.

> [!NOTE]
> Tất cả các bảng đều có khóa chính là `ID` (SERIAL) và các trường audit `CreatedAt`, `UpdatedAt`.

---

## Tổng quan Tables

| # | Bảng | Sheet | Mô tả |
|---|------|-------|-------|
| 1 | [ChuongTrinhDaoTao](#i-chuongtrinhdaotao) | CTDT | Chương trình đào tạo |
| 2 | [NamApDung](#ii-namapdung) | NAD | Danh sách đào tạo năm áp dụng |
| 3 | [QuyetDinhCapPhep](#iii-quyetdinhcapphep) | CPCT | Quyết định cấp phép chương trình chỉ dùng cho chương trình nước ngoài |
| 4 | [ThongTinKiemDinh_CTDT](#iv-thongtinkiemdinh_ctdt) | TTKD | Thông tin kiểm định của chương trình |
| 5 | [GiaHan](#v-giahan) | GH | Danh sách gia hạn chương trình đào tạo |
| 6 | [NgonNguGiangDay](#vi-ngonngugiangday) | NN | Danh sách ngôn ngữ giảng dạy |

---

## I. [ChuongTrinhDaoTao](../tables/ChuongTrinhDaoTao.sql)

Lưu trữ chương trình đào tạo.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | MaNganhDaoTao | VARCHAR(20) | NOT NULL | [`DM_NganhDaoTao(Ma)`](../../danh_muc/tables/DM_NganhDaoTao.sql) | Mã ngành đào tạo |
| 3 | MaChuongTrinhDaoTao | VARCHAR(50) | NOT NULL, UNIQUE | | Mã chương trình đào tạo |
| 4 | TenChuongTrinh | VARCHAR(500) | NOT NULL | | Tên chương trình |
| 5 | TenChuongTrinhTiengAnh | VARCHAR(500) | | | Tên chương trình bằng tiếng Anh |
| 6 | NamBatDauTuyenSinh | INT | NOT NULL | | Năm bắt đầu tuyển sinh |
| 7 | TenCoSoDaoTaoNuocNgoai | VARCHAR(500) | | | Tên cơ sở đào tạo nước ngoài |
| 8 | MaLoaiChuongTrinhDaoTao | INT | NOT NULL | [`DM_LoaiChuongTrinhDaoTao(Ma)`](../../danh_muc/tables/DM_LoaiChuongTrinhDaoTao.sql) | Mã loại chương trình đào tạo |
| 9 | MaHinhThucDaoTao | VARCHAR(10) | NOT NULL | [`DM_HinhThucDaoTao(Ma)`](../../danh_muc/tables/DM_HinhThucDaoTao.sql) | Mã hình thức đào tạo |
| 10 | MaLoaiChuongTrinhLienKetDaoTao | INT | | [`DM_LoaiChuongTrinhLienKetDaoTao(Ma)`](../../danh_muc/tables/DM_LoaiChuongTrinhLienKetDaoTao.sql) | Mã loại chương trình liên kết đào tạo |
| 11 | DiaDiemDaoTao | VARCHAR(500) | | | Địa điểm đào tạo |
| 12 | MaHocCheDaoTao | INT | NOT NULL | [`DM_HocCheDaoTao(Ma)`](../../danh_muc/tables/DM_HocCheDaoTao.sql) | Mã học chế đào tạo |
| 13 | MaQuocGiaTruSoChinh | VARCHAR(10) | | [`DM_QuocTich(Ma)`](../../danh_muc/tables/DM_QuocTich.sql) | Mã quốc gia của trường nước ngoài đặt trụ sở chính |
| 14 | NgayBanHanhChuanDauRa | DATE | NOT NULL | | Ngày tháng năm ban hành Chuẩn đầu ra |
| 15 | MaTrinhDoDaoTao | INT | NOT NULL | [`DM_TrinhDoDaoTao(Ma)`](../../danh_muc/tables/DM_TrinhDoDaoTao.sql) | Mã trình độ đào tạo |
| 16 | ThoiGianDaoTaoChuan | INT | NOT NULL | | Thời gian đào tạo chuẩn |
| 17 | ChuanDauRa | TEXT | | | Chuẩn đầu ra |
| 18 | MaDonViCapBang | INT | | [`DM_DonViCapBang(Ma)`](../../danh_muc/tables/DM_DonViCapBang.sql) | Mã đơn vị cấp bằng |
| 19 | CacLoaiChungChiChapThuan | VARCHAR(500) | | | Các loại chứng chỉ được chấp thuận cho chương trình |
| 20 | DonViThucHienChuongTrinh | VARCHAR(500) | | | Đơn vị thực hiện chương trình |
| 21 | MaTrangThaiChuongTrinh | INT | | [`DM_TrangThaiChuongTrinhDaoTao(Ma)`](../../danh_muc/tables/DM_TrangThaiChuongTrinhDaoTao.sql) | Mã trạng thái chương trình |
| 22 | ChuanDauRaNgoaiNgu | TEXT | | | Chuẩn đầu ra ngoại ngữ |
| 23 | ChuanDauRaTinHoc | TEXT | | | Chuẩn đầu ra tin học |
| 24 | HocPhiTaiVietNam | DECIMAL(18,0) | | | Học phí tại Việt Nam |
| 25 | HocPhiTaiNuocNgoai | DECIMAL(18,0) | | | Học phí tại nước ngoài |

### Indexes

- `IX_CTDT_MaNganhDaoTao`
- `IX_CTDT_MaChuongTrinhDaoTao`
- `IX_CTDT_TenChuongTrinh`
- `IX_CTDT_NamBatDauTuyenSinh`
- `IX_CTDT_MaTrinhDoDaoTao`
- `IX_CTDT_MaTrangThaiChuongTrinh`

---

## II. [NamApDung](../tables/NamApDung.sql)

Lưu trữ danh sách đào tạo năm áp dụng.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | ChuongTrinhDaoTaoID | INT | NOT NULL | [`ChuongTrinhDaoTao(ID)`](../tables/ChuongTrinhDaoTao.sql) | ID chương trình đào tạo |
| 3 | MaChuongTrinhNamApDung | VARCHAR(50) | NOT NULL, UNIQUE | | Mã chương trình theo năm áp dụng |
| 4 | SoTinChiToiThieuTotNghiep | INT | | | Số tín chỉ tối thiểu tốt nghiệp |
| 5 | TongHocPhiToanKhoa | DECIMAL(18,0) | | | Tổng học phí toàn khóa |
| 6 | NamApDung | INT | NOT NULL | | Năm áp dụng |
| 7 | ChiTieuTuyenSinhHangNam | INT | | | Chỉ tiêu tuyển sinh hằng năm |

### Indexes

- `IX_NAD_ChuongTrinhDaoTaoID`
- `IX_NAD_NamApDung`
- `IX_NAD_MaChuongTrinhNamApDung`

---

## III. [QuyetDinhCapPhep](../tables/QuyetDinhCapPhep.sql)

Lưu trữ quyết định cấp phép chương trình đào tạo chỉ dùng cho chương trình nước ngoài.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | ChuongTrinhDaoTaoID | INT | NOT NULL | [`ChuongTrinhDaoTao(ID)`](../tables/ChuongTrinhDaoTao.sql) | ID chương trình đào tạo |
| 3 | MaLoaiQuyetDinh | VARCHAR(2) | NOT NULL | [`DM_LoaiQuyetDinhCTDT(Ma)`](../../danh_muc/tables/DM_LoaiQuyetDinhCTDT.sql) | Mã loại quyết định |
| 4 | SoQuyetDinh | VARCHAR(100) | | | Số quyết định/văn bản phê duyệt |
| 5 | NgayBanHanhQuyetDinh | DATE | | | Ngày tháng năm ban hành quyết định/văn bản phê duyệt |
| 6 | MaHinhThucDaoTao | VARCHAR(10) | NOT NULL | [`DM_HinhThucDaoTao(Ma)`](../../danh_muc/tables/DM_HinhThucDaoTao.sql) | Mã hình thức đào tạo |

### Indexes

- `IX_QDCP_ChuongTrinhDaoTaoID`
- `IX_QDCP_MaLoaiQuyetDinh`
- `IX_QDCP_NgayBanHanhQuyetDinh`

---

## IV. [ThongTinKiemDinh_CTDT](../tables/ThongTinKiemDinh.sql)

Lưu trữ thông tin kiểm định của chương trình.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | ChuongTrinhDaoTaoID | INT | NOT NULL | [`ChuongTrinhDaoTao(ID)`](../tables/ChuongTrinhDaoTao.sql) | ID chương trình đào tạo |
| 3 | MaToChucKiemDinh | VARCHAR(50) | NOT NULL | [`DM_ToChucKiemDinh(Ma)`](../../danh_muc/tables/DM_ToChucKiemDinh.sql) | Mã tổ chức kiểm định |
| 4 | MaKetQuaKiemDinh | VARCHAR(2) | NOT NULL | [`DM_KetQuaKiemDinh(Ma)`](../../danh_muc/tables/DM_KetQuaKiemDinh.sql) | Mã kết quả kiểm định |
| 5 | SoQuyetDinh | VARCHAR(100) | | | Số quyết định |
| 6 | NgayCapChungNhanKiemDinh | DATE | | | Ngày tháng năm cấp chứng nhận kiểm định |
| 7 | ThoiHanKiemDinh | DATE | | | Thời hạn kiểm định |

### Indexes

- `IX_TTKD_CTDT_ChuongTrinhDaoTaoID`
- `IX_TTKD_CTDT_MaToChucKiemDinh`
- `IX_TTKD_CTDT_MaKetQuaKiemDinh`
- `IX_TTKD_CTDT_ThoiHanKiemDinh`

---

## V. [GiaHan](../tables/GiaHan.sql)

Lưu trữ danh sách gia hạn chương trình đào tạo.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | ChuongTrinhDaoTaoID | INT | NOT NULL | [`ChuongTrinhDaoTao(ID)`](../tables/ChuongTrinhDaoTao.sql) | ID chương trình đào tạo |
| 3 | SoQuyetDinhGiaHan | VARCHAR(100) | NOT NULL | | Số quyết định gia hạn |
| 4 | NgayBanHanhVanBanGiaHan | DATE | NOT NULL | | Ngày ban hành văn bản gia hạn |
| 5 | GiaHanLanThu | INT | | | Gia hạn lần thứ |

### Indexes

- `IX_GH_ChuongTrinhDaoTaoID`
- `IX_GH_NgayBanHanhVanBanGiaHan`
- `IX_GH_GiaHanLanThu`

---

## VI. [NgonNguGiangDay](../tables/NgonNguGiangDay.sql)

Lưu trữ danh sách ngôn ngữ giảng dạy.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | ChuongTrinhDaoTaoID | INT | NOT NULL | [`ChuongTrinhDaoTao(ID)`](../tables/ChuongTrinhDaoTao.sql) | ID chương trình đào tạo |
| 3 | MaNgonNguGiangDay | VARCHAR(10) | NOT NULL | [`DM_NgoaiNgu(Ma)`](../../danh_muc/tables/DM_NgoaiNgu.sql) | Mã ngôn ngữ giảng dạy |
| 4 | MaTrinhDoNgonNguDauVao | INT | | [`DM_KhungNangLucNgoaiNgu(Ma)`](../../danh_muc/tables/DM_KhungNangLucNgoaiNgu.sql) | Mã trình độ ngôn ngữ đầu vào |

### Indexes

- `IX_NNGD_ChuongTrinhDaoTaoID`
- `IX_NNGD_MaNgonNguGiangDay`

---
*Cập nhật lần cuối: 18/01/2026*

