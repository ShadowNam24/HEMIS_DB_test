# Views PostgreSQL - Module Ngành đào tạo

Tài liệu mô tả các PostgreSQL Views để đọc và hiển thị dữ liệu ngành đào tạo.

> [!NOTE]
> Tất cả Views đều hiển thị dữ liệu như file import mẫu (excel).

---

## Tổng quan Views

| # | View | Sheet | Mô tả |
|---|------|--------|-------|
| 1 | [V_DanhSachNganh](#i-v_danhsachnganh) | TT | Danh sách ngành đào tạo |
| 2 | [V_ThongTinKhoiNganh](#ii-v_thongtinkhoinganh) | KNDT | Thông tin khối ngành |
| 3 | [V_ThongTinLinhVucDaoTao](#iii-v_thongtinlinhvucdaotao) | LVDT | Thông tin lĩnh vực đào tạo |
| 4 | [V_ThongTinNhomNganhDaoTao](#iv-v_thongtinnhomnganhdaotao) | NNDT | Thông tin nhóm ngành đào tạo |
| 5 | [V_LoaiHinhDaoTaoKhac](#v-v_loaihinhdaotaokhac) | LHDT | Danh sách các loại hình đào tạo khác được cho phép mở ngành |
| 6 | [V_DanhSachHinhThucDaoTao](#vi-v_danhsachhinhthucdaotao) | HTDT | Danh sách hình thức đào tạo |

---

## I. [V_DanhSachNganh](../views/V_DanhSachNganh.sql)

Hiển thị thông tin danh sách ngành đào tạo.

```sql
SELECT * FROM V_DanhSachNganh;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | MaNganhDaoTao | VARCHAR | Mã ngành đào tạo |
| 3 | SoQDMoNganh | VARCHAR | Số quyết định/văn bản cho phép mở ngành |
| 4 | NgayQDMoNganh | VARCHAR | Ngày tháng năm ban hành quyết định/văn bản cho phép mở ngành |
| 5 | MaNganhMoLanDau | VARCHAR | Mã ngành mở lần đầu |
| 6 | TenNganhMoLanDau | VARCHAR | Tên ngành mở lần đầu |
| 7 | CoQuanBanHanh | VARCHAR | Cơ quan ban hành |
| 8 | NguoiKy | VARCHAR | Người ký |
| 9 | SoQDDoiTenNganh | VARCHAR | Số quyết định/văn bản cho phép đổi tên ngành |
| 10 | NgayQDDoiTenNganh | VARCHAR | Ngày tháng năm ban hành quyết định/văn bản cho phép đổi tên ngành |
| 11 | DaoTaoChuyenNgu | VARCHAR | Hình thức đào tạo theo chuyên ngữ |
| 12 | NamBatDauDaoTao | INT | Năm bắt đầu đào tạo |
| 13 | QuyetDinhTuChu | VARCHAR | Quyết định tự chủ |
| 14 | TuChuMoNganh | VARCHAR | Tự chủ mở ngành |
| 15 | KeHoachDTThacSiTienSi | INT | Kế hoạch đào tạo chuẩn thạc sĩ, tiến sĩ |
| 16 | NamTuyenSinhGanNhat | INT | Năm tuyển sinh và đào tạo gần nhất |
| 17 | TongKeHoachDTChuan | INT | Tổng kế hoạch đào tạo chuẩn của ngành |
| 18 | UuTienDaoTaoNhanLuc | VARCHAR | Ưu tiên đào tạo nhân lực Du lịch/CNTT |
| 19 | NamBatDauUuTien | INT | Năm bắt đầu thực hiện ưu tiên đào tạo nhân lực Du lịch/CNTT |
| 20 | SoQDDaoTaoTuXa | VARCHAR | Số quyết định đào tạo từ xa |
| 21 | NgayQDDaoTaoTuXa | VARCHAR | Ngày quyết định đào tạo từ xa |
| 22 | NamBatDauDaoTaoTuXa | INT | Năm bắt đầu đào tạo từ xa |
| 23 | LienKetNuocNgoai | VARCHAR | Ngành đào tạo liên kết nước ngoài |
| 24 | TrangThaiDaoTao | VARCHAR | Trạng thái đào tạo |

---

## II. [V_ThongTinKhoiNganh](../views/V_ThongTinKhoiNganh.sql)

Hiển thị thông tin khối ngành.

```sql
SELECT * FROM V_ThongTinKhoiNganh;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | KhoiNganh | VARCHAR | Mã khối ngành đào tạo |

---

## III. [V_ThongTinLinhVucDaoTao](../views/V_ThongTinLinhVucDaoTao.sql)

Hiển thị thông tin lĩnh vực đào tạo.

```sql
SELECT * FROM V_ThongTinLinhVucDaoTao;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | KhoiNganh | VARCHAR | Mã khối ngành đào tạo |
| 3 | LinhVucDaoTao | VARCHAR | Mã lĩnh vực đào tạo |

---

## IV. [V_ThongTinNhomNganhDaoTao](../views/V_ThongTinNhomNganhDaoTao.sql)

Hiển thị thông tin nhóm ngành đào tạo.

```sql
SELECT * FROM V_ThongTinNhomNganhDaoTao;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | LinhVucDaoTao | VARCHAR | Mã lĩnh vực đào tạo |
| 3 | NhomNganh | VARCHAR | Mã nhóm ngành đào tạo |
| 4 | MaNganhDaoTao | VARCHAR | Mã ngành đào tạo |

---

## V. [V_LoaiHinhDaoTaoKhac](../views/V_LoaiHinhDaoTaoKhac.sql)

Hiển thị loại hình đào tạo khác được cho phép mở ngành.

```sql
SELECT * FROM V_LoaiHinhDaoTaoKhac;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | MaNganhDaoTao | VARCHAR | Mã ngành đào tạo |
| 3 | LoaiHinhDaoTao | VARCHAR | Loại hình đào tạo |
| 4 | SoQDChoPhep | VARCHAR | Số quyết định/văn bản cho phép |
| 5 | NgayQDChoPhep | VARCHAR | Ngày tháng năm ban hành quyết định/văn bản cho phép |

---

## VI. [V_DanhSachHinhThucDaoTao](../views/V_DanhSachHinhThucDaoTao.sql)

Hiển thị danh sách hình thức đào tạo của ngành.

```sql
SELECT * FROM V_DanhSachHinhThucDaoTao;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | MaNganhDaoTao | VARCHAR | Mã ngành đào tạo |
| 3 | HinhThucDaoTao | VARCHAR | Hình thức đào tạo |
| 4 | KeHoachDaoTaoChuan | DECIMAL | Kế hoạch đào tạo chuẩn |

---
*Cập nhật lần cuối: 18/01/2026*