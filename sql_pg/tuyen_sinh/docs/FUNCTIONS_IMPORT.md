# Functions Import PostgreSQL - Module Tuyển sinh

Tài liệu chi tiết về các hàm Import dữ liệu cho module Tuyển sinh.

## Tổng quan

| # | Function | Sheet | Mô tả |
|---|----------|-------|-------|
| 1 | [FN_Import_ChiTieuTuyenSinh](#i-fn_import_chitieutuyensinh) | CTN | Import chỉ tiêu tuyển sinh theo ngành |
| 2 | [FN_Import_DuLieuTrungTuyen](#ii-fn_import_dulieutrungtuyen) | DLTT | Import dữ liệu thí sinh trúng tuyển |

---

## I. [FN_Import_ChiTieuTuyenSinh](../functions/import/FN_Import_ChiTieuTuyenSinh.sql)

### Mô tả
Import chỉ tiêu tuyển sinh theo ngành đào tạo. Hàm thực hiện validate các mã danh mục (Loại hình đào tạo, Ngành đào tạo) trước khi thêm mới bản ghi. **Chỉ hỗ trợ INSERT**, không có logic UPDATE.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_MaLoaiHinhDaoTao` | INT | Có | [`DM_LoaiHinhDaoTao(Ma)`](../../danh_muc/tables/DM_LoaiHinhDaoTao.sql) | Mã loại hình đào tạo |
| 2 | `p_MaNganhDaoTao` | VARCHAR(20) | Có | [`DM_NganhDaoTao(Ma)`](../../danh_muc/tables/DM_NganhDaoTao.sql) | Mã ngành đào tạo |
| 3 | `p_Nam` | INT | Có | | Năm |
| 4 | `p_ChiTieu` | INT | Có | | Chỉ tiêu |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `ChiTieuTuyenSinh` |

---

## II. [FN_Import_DuLieuTrungTuyen](../functions/import/FN_Import_DuLieuTrungTuyen.sql)

### Mô tả
Import thông tin thí sinh trúng tuyển. Hàm thực hiện kiểm tra trùng lặp theo mã tuyển sinh. Nếu đã tồn tại sẽ cập nhật (Update), nếu chưa sẽ thêm mới (Insert). Đồng thời validate các mã danh mục (Đối tượng tuyển sinh, Hình thức tuyển sinh, Đối tượng ưu tiên, Khu vực).

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/Hộ chiếu |
| 2 | `p_HoVaTen` | VARCHAR(200) | Có | | Họ và tên |
| 3 | `p_MaTuyenSinh` | VARCHAR(50) | Có | | Mã tuyển sinh |
| 4 | `p_MaChuongTrinhDaoTao` | VARCHAR(50) | Không | [`ChuongTrinhDaoTao(MaChuongTrinhDaoTao)`](../../chuong_trinh_dao_tao/tables/ChuongTrinhDaoTao.sql) | Mã chương trình đào tạo |
| 5 | `p_KhoaDaoTaoTrungTuyen` | VARCHAR(50) | Không | | Khóa đào tạo trúng tuyển |
| 6 | `p_MaDoiTuongTuyenSinh` | INT | Không | [`DM_DoiTuongDauVao(Ma)`](../../danh_muc/tables/DM_DoiTuongDauVao.sql) | Mã đối tượng đầu vào |
| 7 | `p_MaHinhThucTuyenSinh` | INT | Không | [`DM_HinhThucTuyenSinh(Ma)`](../../danh_muc/tables/DM_HinhThucTuyenSinh.sql) | Mã hình thức tuyển sinh |
| 8 | `p_MaDoiTuongUuTien` | VARCHAR(2) | Không | [`DM_DoiTuongUuTien(Ma)`](../../danh_muc/tables/DM_DoiTuongUuTien.sql) | Mã đối tượng ưu tiên |
| 9 | `p_MaKhuVucTuyenSinh` | INT | Không | [`DM_KhuVucTuyenSinh(Ma)`](../../danh_muc/tables/DM_KhuVucTuyenSinh.sql) | Mã khu vực tuyển sinh |
| 10 | `p_TruongTHPT` | VARCHAR(500) | Không | | Trường THPT |
| 11 | `p_ToHopMonTrungTuyen` | VARCHAR(200) | Không | | Tổ hợp môn xét tuyển |
| 12 | `p_DiemMon1` | DECIMAL(4,2) | Không | | Điểm môn 1 |
| 13 | `p_DiemMon2` | DECIMAL(4,2) | Không | | Điểm môn 2 |
| 14 | `p_DiemMon3` | DECIMAL(4,2) | Không | | Điểm môn 3 |
| 15 | `p_DiemUuTien` | DECIMAL(4,2) | Không | | Điểm ưu tiên |
| 16 | `p_TongDiemXetTuyen` | DECIMAL(5,2) | Không | | Tổng điểm xét tuyển |
| 17 | `p_SoQuyetDinhTrungTuyen` | VARCHAR(100) | Không | | Số quyết định trúng tuyển |
| 18 | `p_NgayBanHanhQDTrungTuyen` | VARCHAR(10) | Không | | Ngày ban hành quyết định trúng tuyển |
| 19 | `p_MaCTDTTotNghiepDaiHoc` | VARCHAR(50) | Không | | Chương trình đào tạo đã tốt nghiệp trình độ đại học |
| 20 | `p_MaNganhTotNghiepDaiHoc` | VARCHAR(20) | Không | | Ngành đã tốt nghiệp trình độ đại học |
| 21 | `p_MaCTDTTotNghiepThacSi` | VARCHAR(50) | Không | | Chương trình đào tạo đã tốt nghiệp trình độ thạc sĩ |
| 22 | `p_MaNganhTotNghiepThacSi` | VARCHAR(20) | Không | | Ngành đã tốt nghiệp trình độ thạc sĩ |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `DuLieuTrungTuyen` |

---
*Cập nhật lần cuối: 19/01/2026*