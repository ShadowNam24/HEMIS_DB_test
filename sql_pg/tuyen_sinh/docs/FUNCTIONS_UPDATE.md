# Functions Update PostgreSQL - Module Tuyển sinh

Tài liệu chi tiết về các hàm Update dữ liệu cho module Tuyển sinh.
Các hàm Update thường yêu cầu ID của bản ghi cần cập nhật và các tham số tùy chọn tương ứng với các trường dữ liệu. Nếu tham số được truyền vào là `NULL` (hoặc rỗng đối với chuỗi), giá trị cũ trong cơ sở dữ liệu sẽ được giữ nguyên (không thay đổi).

## Tổng quan

| # | Function | Sheet | Mô tả |
|---|----------|-------|-------|
| 1 | [FN_Update_ChiTieuTuyenSinh](#i-fn_update_chitieutuyensinh) | CTN | Cập nhật chỉ tiêu tuyển sinh theo ngành |
| 2 | [FN_Update_DuLieuTrungTuyen](#ii-fn_update_dulieutrungtuyen) | DLTT | Cập nhật dữ liệu thí sinh trúng tuyển |

---

## I. [FN_Update_ChiTieuTuyenSinh](../functions/update/FN_Update_ChiTieuTuyenSinh.sql)

### Mô tả
Cập nhật thông tin chỉ tiêu tuyển sinh theo ngành. Chỉ cập nhật các trường được truyền vào (không NULL), các trường NULL sẽ giữ nguyên giá trị cũ.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ChiTieuTuyenSinhID` | INT | Có | | ID bản ghi cần cập nhật |
| 2 | `p_MaLoaiHinhDaoTao` | INT | Không | [`DM_LoaiHinhDaoTao(Ma)`](../../danh_muc/tables/DM_LoaiHinhDaoTao.sql) | Mã loại hình đào tạo |
| 3 | `p_MaNganhDaoTao` | VARCHAR(20) | Không | [`DM_NganhDaoTao(Ma)`](../../danh_muc/tables/DM_NganhDaoTao.sql) | Mã ngành đào tạo |
| 4 | `p_Nam` | INT | Không | | Năm |
| 5 | `p_ChiTieu` | INT | Không | | Chỉ tiêu |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi đã cập nhật |

---

## II. [FN_Update_DuLieuTrungTuyen](../functions/update/FN_Update_DuLieuTrungTuyen.sql)

### Mô tả
Cập nhật thông tin thí sinh trúng tuyển. Chỉ cập nhật các trường được truyền vào (không NULL), các trường NULL sẽ giữ nguyên giá trị cũ.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_DuLieuTrungTuyenID` | INT | Có | | ID bản ghi cần cập nhật |
| 2 | `p_SoCCCD` | VARCHAR(20) | Không | | Số CCCD/Hộ chiếu |
| 3 | `p_HoVaTen` | VARCHAR(200) | Không | | Họ và tên |
| 4 | `p_MaTuyenSinh` | VARCHAR(50) | Không | | Mã tuyển sinh |
| 5 | `p_MaChuongTrinhDaoTao` | VARCHAR(50) | Không | [`ChuongTrinhDaoTao(MaChuongTrinhDaoTao)`](../../chuong_trinh_dao_tao/tables/ChuongTrinhDaoTao.sql) | Mã chương trình đào tạo |
| 6 | `p_KhoaDaoTaoTrungTuyen` | VARCHAR(50) | Không | | Khóa đào tạo trúng tuyển |
| 7 | `p_MaDoiTuongTuyenSinh` | INT | Không | [`DM_DoiTuongDauVao(Ma)`](../../danh_muc/tables/DM_DoiTuongDauVao.sql) | Mã đối tượng đầu vào |
| 8 | `p_MaHinhThucTuyenSinh` | INT | Không | [`DM_HinhThucTuyenSinh(Ma)`](../../danh_muc/tables/DM_HinhThucTuyenSinh.sql) | Mã hình thức tuyển sinh |
| 9 | `p_MaDoiTuongUuTien` | VARCHAR(2) | Không | [`DM_DoiTuongUuTien(Ma)`](../../danh_muc/tables/DM_DoiTuongUuTien.sql) | Mã đối tượng ưu tiên |
| 10 | `p_MaKhuVucTuyenSinh` | INT | Không | [`DM_KhuVucTuyenSinh(Ma)`](../../danh_muc/tables/DM_KhuVucTuyenSinh.sql) | Mã khu vực tuyển sinh |
| 11 | `p_TruongTHPT` | VARCHAR(500) | Không | | Trường THPT |
| 12 | `p_ToHopMonTrungTuyen` | VARCHAR(200) | Không | | Tổ hợp môn xét tuyển |
| 13 | `p_DiemMon1` | DECIMAL(4,2) | Không | | Điểm môn 1 |
| 14 | `p_DiemMon2` | DECIMAL(4,2) | Không | | Điểm môn 2 |
| 15 | `p_DiemMon3` | DECIMAL(4,2) | Không | | Điểm môn 3 |
| 16 | `p_DiemUuTien` | DECIMAL(4,2) | Không | | Điểm ưu tiên |
| 17 | `p_TongDiemXetTuyen` | DECIMAL(5,2) | Không | | Tổng điểm xét tuyển |
| 18 | `p_SoQuyetDinhTrungTuyen` | VARCHAR(100) | Không | | Số quyết định trúng tuyển |
| 19 | `p_NgayBanHanhQDTrungTuyen` | VARCHAR(10) | Không | | Ngày ban hành quyết định trúng tuyển |
| 20 | `p_MaCTDTTotNghiepDaiHoc` | VARCHAR(50) | Không | | Chương trình đào tạo đã tốt nghiệp trình độ đại học |
| 21 | `p_MaNganhTotNghiepDaiHoc` | VARCHAR(20) | Không | | Ngành đã tốt nghiệp trình độ đại học |
| 22 | `p_MaCTDTTotNghiepThacSi` | VARCHAR(50) | Không | | Chương trình đào tạo đã tốt nghiệp trình độ thạc sĩ |
| 23 | `p_MaNganhTotNghiepThacSi` | VARCHAR(20) | Không | | Ngành đã tốt nghiệp trình độ thạc sĩ |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi đã cập nhật |

---
*Cập nhật lần cuối: 19/01/2026*