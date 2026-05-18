# Views PostgreSQL - Module Tuyển sinh

Tài liệu mô tả các PostgreSQL Views để đọc và hiển thị dữ liệu tuyển sinh.

> [!NOTE]
> Tất cả Views đều hiển thị dữ liệu như file import mẫu (excel).

---

## Tổng quan Views

| # | View | Sheet | Mô tả |
|---|------|-------|-------|
| 1 | [V_ChiTieuTuyenSinh](#i-v_chitieutuyensinh) | CTN | Chỉ tiêu tuyển sinh theo ngành |
| 2 | [V_DuLieuTrungTuyen](#ii-v_dulieutrungtuyen) | DLTT | Dữ liệu trúng tuyển |

---

## I. [V_ChiTieuTuyenSinh](../views/V_ChiTieuTuyenSinh.sql)

Chỉ tiêu tuyển sinh theo ngành.

```sql
SELECT * FROM V_ChiTieuTuyenSinh;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID bản ghi |
| 2 | LoaiHinhDaoTao | VARCHAR | Loại hình đào tạo |
| 3 | MaNganhDaoTao | VARCHAR | Mã ngành đào tạo |
| 4 | Nam | INT | Năm |
| 5 | ChiTieu | INT | Chỉ tiêu |

---

## II. [V_DuLieuTrungTuyen](../views/V_DuLieuTrungTuyen.sql)

Dữ liệu trúng tuyển.

```sql
SELECT * FROM V_DuLieuTrungTuyen;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID bản ghi |
| 2 | SoCCCD | VARCHAR | Số CCCD/Hộ chiếu |
| 3 | HoVaTen | VARCHAR | Họ và tên |
| 4 | MaTuyenSinh | VARCHAR | Mã tuyển sinh |
| 5 | MaChuongTrinhDaoTao | VARCHAR | Mã chương trình đào tạo |
| 6 | KhoaDaoTaoTrungTuyen | VARCHAR | Khóa đào tạo trúng tuyển |
| 7 | DoiTuongTuyenSinh | VARCHAR | Đối tượng đầu vào |
| 8 | HinhThucTuyenSinh | VARCHAR | Hình thức tuyển sinh |
| 9 | DoiTuongUuTien | VARCHAR | Đối tượng ưu tiên |
| 10 | KhuVucTuyenSinh | VARCHAR | Khu vực tuyển sinh |
| 11 | TruongTHPT | VARCHAR | Trường THPT |
| 12 | ToHopMonTrungTuyen | VARCHAR | Tổ hợp môn xét tuyển |
| 13 | DiemMon1 | DECIMAL | Điểm môn 1 |
| 14 | DiemMon2 | DECIMAL | Điểm môn 2 |
| 15 | DiemMon3 | DECIMAL | Điểm môn 3 |
| 16 | DiemUuTien | DECIMAL | Điểm ưu tiên |
| 17 | TongDiemXetTuyen | DECIMAL | Tổng điểm xét tuyển |
| 18 | SoQuyetDinhTrungTuyen | VARCHAR | Số quyết định trúng tuyển |
| 19 | NgayBanHanhQDTrungTuyen | VARCHAR | Ngày ban hành quyết định trúng tuyển |
| 20 | MaCTDTTotNghiepDaiHoc | VARCHAR | Chương trình đào tạo đã tốt nghiệp trình độ đại học |
| 21 | NganhTotNghiepDaiHoc | VARCHAR | Ngành đã tốt nghiệp trình độ đại học |
| 22 | MaCTDTTotNghiepThacSi | VARCHAR | Chương trình đào tạo đã tốt nghiệp trình độ thạc sĩ |
| 23 | NganhTotNghiepThacSi | VARCHAR | Ngành đã tốt nghiệp trình độ thạc sĩ |

---
*Cập nhật lần cuối: 19/01/2026*