# Functions Import PostgreSQL - Module Văn bằng chứng chỉ

Tài liệu chi tiết về các hàm Import dữ liệu cho module Văn bằng chứng chỉ.

## Tổng quan

| # | Function | Sheet | Mô tả |
|---|----------|-------|-------|
| 1 | [FN_Import_VanBang](#i-fn_import_vanbang) | VanBang | Danh sách văn bằng, chứng chỉ |

---

## I. [FN_Import_VanBang](../functions/import/FN_Import_VanBang.sql)

### Mô tả
Import danh sách văn bằng, chứng chỉ. Hàm thực hiện kiểm tra trùng lặp theo số hiệu văn bằng. Nếu đã tồn tại sẽ cập nhật (Update), nếu chưa sẽ thêm mới (Insert). Đồng thời validate các mã danh mục.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_SoCCCD` | VARCHAR(50) | Có | | Số CCCD/Hộ chiếu |
| 2 | `p_HoVaTen` | VARCHAR(255) | Có | | Họ và tên |
| 3 | `p_TenVanBang` | VARCHAR(255) | Có | | Tên văn bằng |
| 4 | `p_MaChuongTrinhDaoTao` | VARCHAR(50) | Có | [`ChuongTrinhDaoTao(MaChuongTrinhDaoTao)`](../../chuong_trinh_dao_tao/tables/ChuongTrinhDaoTao.sql) | Mã Chương trình đào tạo |
| 5 | `p_NamTotNghiep` | INT | Có | | Năm tốt nghiệp |
| 6 | `p_MaLoaiTotNghiep` | VARCHAR(2) | Có | [`DM_LoaiTotNghiep(Ma)`](../../danh_muc/tables/DM_LoaiTotNghiep.sql) | Mã loại tốt nghiệp |
| 7 | `p_SoQuyetDinhCongNhanTotNghiep` | VARCHAR(100) | Có | | Số quyết định công nhận tốt nghiệp |
| 8 | `p_NgayQuyetDinhCongNhanTotNghiep` | VARCHAR(10) | Có | | Ngày quyết định công nhận tốt nghiệp |
| 9 | `p_SoHieuVanBang` | VARCHAR(100) | Có | | Số hiệu văn bằng |
| 10 | `p_SoVaoSoGocCapVanBang` | VARCHAR(100) | Có | | Số vào sổ gốc cấp văn bằng |
| 11 | `p_TenDonViCapBang` | VARCHAR(255) | Không | | Tên đơn vị bằng cấp |
| 12 | `p_NgayCap` | VARCHAR(10) | Không | | Ngày tháng năm cấp |
| 13 | `p_SoQuyetDinhThanhLapHoiDong` | VARCHAR(100) | Không | | Số quyết định thành lập hội đồng đánh giá luận văn/luận án |
| 14 | `p_NgayBaoVe` | VARCHAR(10) | Không | | Ngày tháng năm bảo vệ |
| 15 | `p_LinkFileScan` | VARCHAR(1000) | Không | | Link,file Scan |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | Trạng thái: `INSERTED`, `UPDATED` hoặc lỗi bắt đầu bằng `ERROR\|...` |
| 2 | `ID` | INT | ID của bản ghi trong bảng `VanBang` (nếu thành công) |

---
*Cập nhật lần cuối: 19/01/2026*
