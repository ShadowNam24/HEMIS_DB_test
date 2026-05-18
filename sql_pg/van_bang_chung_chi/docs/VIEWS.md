# Views PostgreSQL - Module Văn bằng chứng chỉ

Tài liệu mô tả các PostgreSQL Views để đọc và hiển thị dữ liệu văn bằng chứng chỉ.

> [!NOTE]
> Tất cả Views đều hiển thị dữ liệu như file import mẫu (excel).

---

## Tổng quan Views

| # | View | Sheet | Mô tả |
|---|------|-------|-------|
| 1 | [V_VanBang](#i-v_vanbang) | VanBang | Danh sách văn bằng, chứng chỉ |

---

## I. [V_VanBang](../views/V_VanBang.sql)

Hiển thị danh sách văn bằng, chứng chỉ.

```sql
SELECT * FROM V_VanBang;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 3 | HoVaTen | VARCHAR | Họ và tên |
| 4 | TenVanBang | VARCHAR | Tên văn bằng |
| 5 | MaChuongTrinhDaoTao | VARCHAR | Mã Chương trình đào tạo |
| 6 | TenDonViCapBang | VARCHAR | Tên đơn vị bằng cấp |
| 7 | NgayCap | VARCHAR | Ngày tháng năm cấp |
| 8 | NamTotNghiep | INT | Năm tốt nghiệp |
| 9 | LoaiTotNghiep | VARCHAR | Loại tốt nghiệp |
| 10 | SoQuyetDinhCongNhanTotNghiep | VARCHAR | Số quyết định công nhận tốt nghiệp |
| 11 | NgayQuyetDinhCongNhanTotNghiep | VARCHAR | Ngày quyết định công nhận tốt nghiệp |
| 12 | SoHieuVanBang | VARCHAR | Số hiệu văn bằng |
| 13 | SoVaoSoGocCapVanBang | VARCHAR | Số vào sổ gốc cấp văn bằng |
| 14 | SoQuyetDinhThanhLapHoiDong | VARCHAR | Số quyết định thành lập hội đồng đánh giá luận văn/luận án |
| 15 | NgayBaoVe | VARCHAR | Ngày tháng năm bảo vệ |
| 16 | LinkFileScan | VARCHAR | Link,file Scan |

---
*Cập nhật lần cuối: 19/01/2026*
