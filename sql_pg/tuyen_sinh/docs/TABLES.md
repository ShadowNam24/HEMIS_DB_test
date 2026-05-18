# Tables PostgreSQL - Module Tuyển sinh

Tài liệu mô tả chi tiết 2 bảng PostgreSQL trong module Tuyển sinh.

> [!NOTE]
> Tất cả các bảng đều có khóa chính là `ID` (SERIAL) và các trường audit `CreatedAt`, `UpdatedAt`.

---

## Tổng quan Tables

| # | Bảng | Sheet | Mô tả |
|---|------|-------|-------|
| 1 | [ChiTieuTuyenSinh](#i-chitieutuyensinh) | CTN | Chỉ tiêu tuyển sinh theo ngành |
| 2 | [DuLieuTrungTuyen](#ii-dulieutrungtuyen) | DLTT | Dữ liệu trúng tuyển |

---

## I. [ChiTieuTuyenSinh](../tables/ChiTieuTuyenSinh.sql)

Chỉ tiêu tuyển sinh theo ngành.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | MaLoaiHinhDaoTao | INT | NOT NULL | [`DM_LoaiHinhDaoTao(Ma)`](../../danh_muc/tables/DM_LoaiHinhDaoTao.sql) | Mã loại hình đào tạo |
| 3 | MaNganhDaoTao | VARCHAR(20) | NOT NULL | [`DM_NganhDaoTao(Ma)`](../../danh_muc/tables/DM_NganhDaoTao.sql) | Mã ngành đào tạo |
| 4 | Nam | INT | NOT NULL | | Năm |
| 5 | ChiTieu | INT | NOT NULL | | Chỉ tiêu |

### Indexes

- `IX_CTTS_MaLoaiHinhDaoTao`
- `IX_CTTS_MaNganhDaoTao`
- `IX_CTTS_Nam`

---

## II. [DuLieuTrungTuyen](../tables/DuLieuTrungTuyen.sql)

Dữ liệu trúng tuyển.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | SoCCCD | VARCHAR(20) | NOT NULL, UNIQUE | | Số CCCD/Hộ chiếu |
| 3 | HoVaTen | VARCHAR(200) | NOT NULL | | Họ và tên |
| 4 | MaTuyenSinh | VARCHAR(50) | NOT NULL, UNIQUE | | Mã tuyển sinh |
| 5 | MaChuongTrinhDaoTao | VARCHAR(50) | | [`ChuongTrinhDaoTao(MaChuongTrinhDaoTao)`](../../chuong_trinh_dao_tao/tables/ChuongTrinhDaoTao.sql) | Mã chương trình đào tạo |
| 6 | KhoaDaoTaoTrungTuyen | VARCHAR(50) | | | Khóa đào tạo trúng tuyển |
| 7 | MaDoiTuongTuyenSinh | INT | | [`DM_DoiTuongDauVao(Ma)`](../../danh_muc/tables/DM_DoiTuongDauVao.sql) | Mã đối tượng đầu vào |
| 8 | MaHinhThucTuyenSinh | INT | | [`DM_HinhThucTuyenSinh(Ma)`](../../danh_muc/tables/DM_HinhThucTuyenSinh.sql) | Mã hình thức tuyển sinh |
| 9 | MaDoiTuongUuTien | VARCHAR(2) | | [`DM_DoiTuongUuTien(Ma)`](../../danh_muc/tables/DM_DoiTuongUuTien.sql) | Mã đối tượng ưu tiên |
| 10 | MaKhuVucTuyenSinh | INT | | [`DM_KhuVucTuyenSinh(Ma)`](../../danh_muc/tables/DM_KhuVucTuyenSinh.sql) | Mã khu vực tuyển sinh |
| 11 | TruongTHPT | VARCHAR(500) | | | Trường THPT |
| 12 | ToHopMonTrungTuyen | VARCHAR(200) | | | Tổ hợp môn xét tuyển |
| 13 | DiemMon1 | DECIMAL(4,2) | | | Điểm môn 1 |
| 14 | DiemMon2 | DECIMAL(4,2) | | | Điểm môn 2 |
| 15 | DiemMon3 | DECIMAL(4,2) | | | Điểm môn 3 |
| 16 | DiemUuTien | DECIMAL(4,2) | | | Điểm ưu tiên |
| 17 | TongDiemXetTuyen | DECIMAL(5,2) | | | Tổng điểm xét tuyển |
| 18 | SoQuyetDinhTrungTuyen | VARCHAR(100) | | | Số quyết định trúng tuyển |
| 19 | NgayBanHanhQDTrungTuyen | DATE | | | Ngày ban hành quyết định trúng tuyển |
| 20 | MaCTDTTotNghiepDaiHoc | VARCHAR(50) | | | Chương trình đào tạo đã tốt nghiệp trình độ đại học |
| 21 | MaNganhTotNghiepDaiHoc | VARCHAR(20) | | | Ngành đã tốt nghiệp trình độ đại học |
| 22 | MaCTDTTotNghiepThacSi | VARCHAR(50) | | | Chương trình đào tạo đã tốt nghiệp trình độ thạc sĩ |
| 23 | MaNganhTotNghiepThacSi | VARCHAR(20) | | | Ngành đã tốt nghiệp trình độ thạc sĩ |

### Indexes

- `IX_DLTT_SoCCCD`
- `IX_DLTT_MaTuyenSinh`
- `IX_DLTT_HoVaTen`
- `IX_DLTT_MaDoiTuongTuyenSinh`
- `IX_DLTT_MaHinhThucTuyenSinh`
- `IX_DLTT_MaDoiTuongUuTien`
- `IX_DLTT_MaKhuVucTuyenSinh`
- `IX_DLTT_MaChuongTrinhDaoTao`

---
*Cập nhật lần cuối: 19/01/2026*