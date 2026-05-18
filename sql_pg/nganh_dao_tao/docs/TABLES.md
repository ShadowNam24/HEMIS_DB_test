# Tables PostgreSQL - Module Ngành đào tạo

Tài liệu mô tả chi tiết 6 bảng PostgreSQL trong module Ngành đào tạo.

> [!NOTE]
> Tất cả các bảng đều có khóa chính là `ID` (SERIAL) và các trường audit `CreatedAt`, `UpdatedAt`.

---

## Tổng quan Tables

| # | Bảng | Sheet | Mô tả |
|---|------|-------|-------|
| 1 | [DanhSachNganh](#i-danhsachnganh) | TT | Danh sách ngành đào tạo |
| 2 | [ThongTinKhoiNganh](#ii-thongtinkhoinganh) | KNDT | Thông tin khối ngành |
| 3 | [ThongTinLinhVucDaoTao](#iii-thongtinlinhvucdaotao) | LVDT | Thông tin lĩnh vực đào tạo |
| 4 | [ThongTinNhomNganhDaoTao](#iv-thongtinnhomnganhdaotao) | NNDT | Thông tin nhóm ngành đào tạo |
| 5 | [LoaiHinhDaoTaoKhac](#v-loaihinhdaotaokhac) | LHDT | Danh sách các loại hình đào tạo khác được cho phép mở ngành |
| 6 | [DanhSachHinhThucDaoTao](#vi-danhsachhinhthucdaotao) | HTDT | Danh sách hình thức đào tạo |

---

## I. [DanhSachNganh](../tables/DanhSachNganh.sql)

Danh sách ngành đào tạo.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | MaNganhDaoTao | VARCHAR(20) | NOT NULL, UNIQUE | [`DM_NganhDaoTao(Ma)`](../../danh_muc/tables/DM_NganhDaoTao.sql) | Mã ngành đào tạo |
| 3 | SoQDMoNganh | VARCHAR(100) | NOT NULL | | Số quyết định/văn bản cho phép mở ngành |
| 4 | NgayQDMoNganh | DATE | | | Ngày tháng năm ban hành quyết định/văn bản cho phép mở ngành |
| 5 | MaNganhMoLanDau | VARCHAR(20) | NOT NULL | | Mã ngành mở lần đầu |
| 6 | TenNganhMoLanDau | VARCHAR(500) | NOT NULL | | Tên ngành mở lần đầu |
| 7 | CoQuanBanHanh | VARCHAR(500) | | | Cơ quan ban hành |
| 8 | NguoiKy | VARCHAR(200) | | | Người ký |
| 9 | SoQDDoiTenNganh | VARCHAR(100) | NOT NULL | | Số quyết định/văn bản cho phép đổi tên ngành |
| 10 | NgayQDDoiTenNganh | DATE | NOT NULL | | Ngày tháng năm ban hành quyết định/văn bản cho phép đổi tên ngành |
| 11 | MaDaoTaoChuyenNgu | INT | | [`DM_LuaChon(Ma)`](../../danh_muc/tables/DM_LuaChon.sql) | Mã lựa chọn hình thức đào tạo theo chuyên ngữ |
| 12 | NamBatDauDaoTao | INT | NOT NULL | | Năm bắt đầu đào tạo |
| 13 | MaQuyetDinhTuChu | VARCHAR(2) | | [`DM_QuyetDinhTuChu(Ma)`](../../danh_muc/tables/DM_QuyetDinhTuChu.sql) | Mã quyết định tự chủ |
| 14 | MaTuChuMoNganh | VARCHAR(2) | | [`DM_TuChuMoNganh(Ma)`](../../danh_muc/tables/DM_TuChuMoNganh.sql) | Mã tự chủ mở ngành |
| 15 | KeHoachDTThacSiTienSi | INT | | | Kế hoạch đào tạo chuẩn thạc sĩ, tiến sĩ |
| 16 | NamTuyenSinhGanNhat | INT | NOT NULL | | Năm tuyển sinh và đào tạo gần nhất |
| 17 | TongKeHoachDTChuan | INT | | | Tổng kế hoạch đào tạo chuẩn của ngành |
| 18 | MaUuTienDaoTaoNhanLuc | INT | | [`DM_LuaChon(Ma)`](../../danh_muc/tables/DM_LuaChon.sql) | Mã lựa chọn ưu tiên đào tạo nhân lực Du lịch/CNTT |
| 19 | NamBatDauUuTien | INT | | | Năm bắt đầu thực hiện ưu tiên đào tạo nhân lực Du lịch/CNTT |
| 20 | SoQDDaoTaoTuXa | VARCHAR(100) | | | Số quyết định đào tạo từ xa |
| 21 | NgayQDDaoTaoTuXa | DATE | | | Ngày quyết định đào tạo từ xa |
| 22 | NamBatDauDaoTaoTuXa | INT | | | Năm bắt đầu đào tạo từ xa |
| 23 | MaLienKetNuocNgoai | INT | | [`DM_LuaChon(Ma)`](../../danh_muc/tables/DM_LuaChon.sql) | Mã lựa chọn ngành đào tạo liên kết nước ngoài |
| 24 | MaTrangThaiDaoTao | INT | DEFAULT 1 | [`DM_TrangThaiDaoTao(Ma)`](../../danh_muc/tables/DM_TrangThaiDaoTao.sql) | Mã trạng thái đào tạo |

### Indexes

- `IX_DSNganh_MaNganhDaoTao`
- `IX_DSNganh_NamBatDauDaoTao`
- `IX_DSNganh_MaTrangThaiDaoTao`
- `IX_DSNganh_NamTuyenSinhGanNhat`

---

## II. [ThongTinKhoiNganh](../tables/ThongTinKhoiNganh.sql)

Thông tin khối ngành.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | MaKhoiNganh | VARCHAR(10) | NOT NULL, UNIQUE | [`DM_KhoiNganh(Ma)`](../../danh_muc/tables/DM_KhoiNganh.sql) | Mã khối ngành đào tạo |

### Indexes

- `IX_TTKhoiNganh_MaKhoiNganh`

---

## III. [ThongTinLinhVucDaoTao](../tables/ThongTinLinhVucDaoTao.sql)

Thông tin lĩnh vực đào tạo.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | MaKhoiNganh | VARCHAR(10) | NOT NULL | [`DM_KhoiNganh(Ma)`](../../danh_muc/tables/DM_KhoiNganh.sql) | Mã khối ngành đào tạo |
| 3 | MaLinhVucDaoTao | INT | NOT NULL | [`DM_LinhVucDaoTao(Ma)`](../../danh_muc/tables/DM_LinhVucDaoTao.sql) | Mã lĩnh vực đào tạo |

### Indexes

- `IX_TTLinhVuc_MaKhoiNganh`
- `IX_TTLinhVuc_MaLinhVucDaoTao`

---

## IV. [ThongTinNhomNganhDaoTao](../tables/ThongTinNhomNganhDaoTao.sql)

Thông tin nhóm ngành đào tạo.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | MaLinhVucDaoTao | INT | NOT NULL | [`DM_LinhVucDaoTao(Ma)`](../../danh_muc/tables/DM_LinhVucDaoTao.sql) | Mã lĩnh vực đào tạo |
| 3 | MaNhomNganh | VARCHAR(10) | NOT NULL | [`DM_NhomNganh(Ma)`](../../danh_muc/tables/DM_NhomNganh.sql) | Mã nhóm ngành đào tạo |
| 4 | MaNganhDaoTao | VARCHAR(20) | NOT NULL | [`DM_NganhDaoTao(Ma)`](../../danh_muc/tables/DM_NganhDaoTao.sql) | Mã ngành đào tạo |

### Indexes

- `IX_TTNhomNganh_MaLinhVucDaoTao`
- `IX_TTNhomNganh_MaNhomNganh`
- `IX_TTNhomNganh_MaNganhDaoTao`

---

## V. [LoaiHinhDaoTaoKhac](../tables/LoaiHinhDaoTaoKhac.sql)

Danh sách các loại hình đào tạo khác được cho phép mở ngành.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | MaNganhDaoTao | VARCHAR(20) | NOT NULL | [`DM_NganhDaoTao(Ma)`](../../danh_muc/tables/DM_NganhDaoTao.sql) | Mã ngành đào tạo |
| 3 | MaLoaiHinhDaoTao | INT | NOT NULL | [`DM_LoaiHinhDaoTao(Ma)`](../../danh_muc/tables/DM_LoaiHinhDaoTao.sql) | Loại hình đào tạo |
| 4 | SoQDChoPhep | VARCHAR(100) | | | Số quyết định/văn bản cho phép |
| 5 | NgayQDChoPhep | DATE | | | Ngày tháng năm ban hành quyết định/văn bản cho phép |

### Indexes

- `IX_LoaiHinhDTK_MaNganhDaoTao`
- `IX_LoaiHinhDTK_MaLoaiHinhDaoTao`

---

## VI. [DanhSachHinhThucDaoTao](../tables/DanhSachHinhThucDaoTao.sql)

Danh sách hình thức đào tạo.

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** | | ID tự tăng |
| 2 | MaNganhDaoTao | VARCHAR(20) | NOT NULL | [`DM_NganhDaoTao(Ma)`](../../danh_muc/tables/DM_NganhDaoTao.sql) | Mã ngành đào tạo |
| 3 | MaHinhThucDaoTaoTheoHTTS | INT | NOT NULL | [`DM_HinhThucDaoTaoTheoHTTS(Ma)`](../../danh_muc/tables/DM_HinhThucDaoTaoTheoHTTS.sql) | Hình thức đào tạo |
| 4 | KeHoachDaoTaoChuan | DECIMAL(5,2) | NOT NULL, >= 0 | | Kế hoạch đào tạo chuẩn |

### Indexes

- `IX_DSHinhThuc_MaNganhDaoTao`
- `IX_DSHinhThuc_MaHinhThucDaoTaoTheoHTTS`

---
*Cập nhật lần cuối: 18/01/2026*