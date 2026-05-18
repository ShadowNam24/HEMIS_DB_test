# Functions Update PostgreSQL - Module Văn bằng chứng chỉ

Tài liệu chi tiết về các hàm Update dữ liệu cho module Văn bằng chứng chỉ.
Các hàm Update thường yêu cầu ID của bản ghi cần cập nhật và các tham số tùy chọn tương ứng với các trường dữ liệu. Nếu tham số được truyền vào là `NULL` (hoặc rỗng đối với chuỗi), giá trị cũ trong cơ sở dữ liệu sẽ được giữ nguyên (không thay đổi).

## Tổng quan

| # | Function | Sheet | Mô tả |
|---|----------|-------|-------|
| 1 | [FN_Update_VanBang](#i-fn_update_vanbang) | VanBang | Danh sách văn bằng, chứng chỉ |

---

## I. [FN_Update_VanBang](../functions/update/FN_Update_VanBang.sql)

### Mô tả
Cập nhật danh sách văn bằng, chứng chỉ.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi Văn bằng |
| 2 | `p_SoCCCD` | VARCHAR(50) | Không | | Số CCCD/Hộ chiếu |
| 3 | `p_HoVaTen` | VARCHAR(255) | Không | | Họ và tên |
| 4 | `p_TenVanBang` | VARCHAR(255) | Không | | Tên văn bằng |
| 5 | `p_MaChuongTrinhDaoTao` | VARCHAR(50) | Không | [`ChuongTrinhDaoTao(MaChuongTrinhDaoTao)`](../../chuong_trinh_dao_tao/tables/ChuongTrinhDaoTao.sql) | Mã Chương trình đào tạo |
| 6 | `p_TenDonViCapBang` | VARCHAR(255) | Không | | Tên đơn vị bằng cấp |
| 7 | `p_NgayCap` | VARCHAR(10) | Không | | Ngày tháng năm cấp |
| 8 | `p_NamTotNghiep` | INT | Không | | Năm tốt nghiệp |
| 9 | `p_MaLoaiTotNghiep` | VARCHAR(2) | Không | [`DM_LoaiTotNghiep(Ma)`](../../danh_muc/tables/DM_LoaiTotNghiep.sql) | Mã loại tốt nghiệp |
| 10 | `p_SoQuyetDinhCongNhanTotNghiep` | VARCHAR(100) | Không | | Số quyết định công nhận tốt nghiệp |
| 11 | `p_NgayQuyetDinhCongNhanTotNghiep` | VARCHAR(10) | Không | | Ngày quyết định công nhận tốt nghiệp |
| 12 | `p_SoHieuVanBang` | VARCHAR(100) | Không | | Số hiệu văn bằng |
| 13 | `p_SoVaoSoGocCapVanBang` | VARCHAR(100) | Không | | Số vào sổ gốc cấp văn bằng |
| 14 | `p_SoQuyetDinhThanhLapHoiDong` | VARCHAR(100) | Không | | Số quyết định thành lập hội đồng đánh giá luận văn/luận án |
| 15 | `p_NgayBaoVe` | VARCHAR(10) | Không | | Ngày tháng năm bảo vệ |
| 16 | `p_LinkFileScan` | VARCHAR(1000) | Không | | Link,file Scan |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi đã cập nhật |

---
*Cập nhật lần cuối: 19/01/2026*
