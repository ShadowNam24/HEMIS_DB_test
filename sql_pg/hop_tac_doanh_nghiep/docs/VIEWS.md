# Views PostgreSQL - Module Hợp tác doanh nghiệp

Tài liệu mô tả các PostgreSQL Views để đọc và hiển thị dữ liệu hợp tác doanh nghiệp.

> [!NOTE]
> Tất cả Views đều hiển thị dữ liệu như file import mẫu (excel).

---

## Tổng quan Views

| # | View | Sheet | Mô tả |
|---|------|--------|-------|
| 1 | [V_ToChucHopTacDoanhNghiep](#i-v_tochuchoptacdoanhnghiep) | TCHTDN | Danh sách tổ chức hợp tác doanh nghiệp |

---

## I. [V_ToChucHopTacDoanhNghiep](../views/V_ToChucHopTacDoanhNghiep.sql)

Hiển thị danh sách tổ chức hợp tác doanh nghiệp.

```sql
SELECT * FROM V_ToChucHopTacDoanhNghiep;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID bản ghi |
| 2 | MaHopTacDoanhNghiep | VARCHAR(50) | Mã hợp tác doanh nghiệp |
| 3 | TenHopTacDoanhNghiep | VARCHAR(500) | Tên hợp tác doanh nghiệp |
| 4 | NoiDungHopTac | TEXT | Nội dung hợp tác |
| 5 | NgayKyKet | VARCHAR(10) | Ngày tháng năm ký kết |
| 6 | KetQuaHopTac | TEXT | Kết quả hợp tác |
| 7 | LoaiDeAn | VARCHAR(500) | Loại đề án |
| 8 | GiaTriGiaoDichKHCN | DECIMAL(18,2) | Giá trị giao dịch của thị trường KH&CN |

---
*Cập nhật lần cuối: 18/01/2026*