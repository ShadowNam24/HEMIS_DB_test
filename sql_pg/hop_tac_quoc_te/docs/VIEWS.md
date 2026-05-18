# Views PostgreSQL - Module Hợp tác quốc tế

Tài liệu mô tả các PostgreSQL Views để đọc và hiển thị dữ liệu hợp tác quốc tế.

> [!NOTE]
> Tất cả Views đều hiển thị dữ liệu như file import mẫu (excel).

---

## Tổng quan View

| # | View | Mô tả |
|---|------|-------|
| 1 | [V_ToChucHopTacQuocTe](#i-v_tochuchoptacquocte) | Tổ chức hợp tác quốc tế |
| 2 | [V_ThongTinHopTacVoiToChuc](#ii-v_thongtinhoptacvoitochuc) | Thông tin hợp tác với tổ chức |
| 3 | [V_DoanCongTac](#iii-v_doancongtac) | Đoàn công tác |
| 4 | [V_ThanhPhanDoanCongTac](#iv-v_thanhphandoancongtac) | Thành phần tham gia đoàn công tác |
| 5 | [V_LuuHocSinh](#v-v_luuhocsinh) | Lưu học sinh/Sinh viên nước ngoài |
| 6 | [V_GiangVienDuocCuDiDaoTao](#vi-v_giangvienduoccudidaotao) | Giảng viên được cử đi đào tạo |
| 7 | [V_GiangVienDuocCuDiGiangDayNCKH](#vii-v_giangvienduoccudigiangdayNCKH) | Giảng viên được cử đi giảng dạy/NCKH |
| 8 | [V_HoiThaoHoiNghi](#viii-v_hoithaohoinghi) | Hội thảo/hội nghị |
| 9 | [V_ThoaThuanHopTacQuocTe](#ix-v_thoathuanhoptacquocte) | Thỏa thuận hợp tác quốc tế |
| 10 | [V_DeAnDuAnChuongTrinh](#x-v_deanduanchuongtrinh) | Đề án/dự án/chương trình |

---

## I. [V_ToChucHopTacQuocTe](../views/V_ToChucHopTacQuocTe.sql)

Hiển thị danh sách các tổ chức, cơ sở giáo dục hợp tác quốc tế.

### Các cột

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| ID | INT | ID tổ chức |
| MaHopTac | VARCHAR | Mã hợp tác |
| TenToChuc | VARCHAR | Tên tổ chức |
| QuocGia | VARCHAR | Tên quốc gia |
| NoiDung | TEXT | Nội dung hợp tác |
| ThoiGianKyKet | VARCHAR | Thời gian ký kết |
| KetQuaHopTac | TEXT | Kết quả hợp tác |
| LoaiToChuc | VARCHAR | Loại tổ chức |

```sql
SELECT * FROM V_ToChucHopTacQuocTe;
```

---

## II. [V_ThongTinHopTacVoiToChuc](../views/V_ThongTinHopTacVoiToChuc.sql)

Hiển thị thông tin chi tiết hợp tác với từng tổ chức.

### Các cột

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| ID | INT | ID thông tin hợp tác |
| MaHopTac | VARCHAR | Mã hợp tác |
| ThoiGianHopTacTu | VARCHAR | Thời gian bắt đầu hợp tác |
| ThoiGianHopTacDen | VARCHAR | Thời gian kết thúc hợp tác |
| TenThoaThuan | VARCHAR | Tên thỏa thuận |
| ThongTinLienHeDoiTac | TEXT | Thông tin liên hệ đối tác |
| MucTieu | TEXT | Mục tiêu hợp tác |
| DonViTrienKhai | VARCHAR | Đơn vị triển khai |
| HinhThucHopTac | VARCHAR | Hình thức hợp tác (từ DM_HopTac) |
| SanPhamChinh | TEXT | Sản phẩm chính |

```sql
SELECT * FROM V_ThongTinHopTacVoiToChuc 
```

---

## III. [V_DoanCongTac](../views/V_DoanCongTac.sql)

Hiển thị danh sách đoàn công tác quốc tế.

### Các cột

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| ID | INT | ID đoàn công tác |
| MaDoanCongTac | VARCHAR | Mã đoàn công tác |
| TenDoanCongTac | VARCHAR | Tên đoàn công tác |
| PhanLoaiDoanVaoRa | VARCHAR | Phân loại đoàn ra/đoàn vào |
| SoQuyetDinh | VARCHAR | Số quyết định |
| NgayQuyetDinh | VARCHAR | Ngày quyết định |
| QuocGia | VARCHAR | Quốc gia đoàn được cử |
| ThoiGianBatDau | VARCHAR | Thời gian bắt đầu |
| ThoiGianKetThuc | VARCHAR | Thời gian kết thúc |
| MucDichCongTac | TEXT | Mục đích công tác |
| KetQuaCongTac | TEXT | Kết quả công tác |


```sql
SELECT * FROM V_DoanCongTac;
```
---

## IV. [V_ThanhPhanDoanCongTac](../views/V_ThanhPhanDoanCongTac.sql)

Hiển thị thành phần tham gia đoàn công tác.

### Các cột

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| ID | INT | ID thành phần đoàn công tác |
| MaDoanCongTac | VARCHAR | Mã đoàn công tác |
| MaCanBo | VARCHAR | CCCD/CMND/Hộ chiếu của cán bộ |
| VaiTroThamGia | VARCHAR | Vai trò tham gia |


```sql
SELECT * FROM V_ThanhPhanDoanCongTac 
```

---

## V. [V_LuuHocSinh](../views/V_LuuHocSinh.sql)

Hiển thị danh sách lưu học sinh/sinh viên nước ngoài.

### Các cột

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| ID | INT | ID bản ghi lưu học sinh/sinh viên nước ngoài |
| MaNguoiHoc | VARCHAR | CCCD/CMND/Hộ chiếu của người học |
| NguonKinhPhi | VARCHAR | Nguồn kinh phí|
| LoaiLuuHocSinh | VARCHAR | Loại lưu học sinh |


```sql
SELECT * FROM V_LuuHocSinh;
```

---

## VI. [V_GiangVienDuocCuDiDaoTao](../views/V_GiangVienDuocCuDiDaoTao.sql)

Hiển thị danh sách giảng viên được cơ sở cử đi đào tạo ở nước ngoài.

### Các cột

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| ID | INT | ID bản ghi |
| MaCanBo | VARCHAR | CCCD/CMND/Hộ chiếu của cán bộ |
| ThoiGianBatDau | VARCHAR | Thời gian bắt đầu |
| ThoiGianKetThuc | VARCHAR | Thời gian kết thúc |
| HinhThucThamGia | VARCHAR | Hình thức tham gia |
| QuocGiaDen | VARCHAR | Quốc gia đến |
| TenCoSoGiaoDucNuocNgoai | VARCHAR | Tên cơ sở giáo dục nước ngoài |
| TinhTrang | VARCHAR | Tình trạng |
| NguonKinhPhi | VARCHAR | Nguồn kinh phí |


```sql
SELECT * FROM V_GiangVienDuocCuDiDaoTao 
```

---

## VII. [V_GiangVienDuocCuDiGiangDayNCKH](../views/V_GiangVienDuocCuDiGiangDayNCKH.sql)

Hiển thị danh sách giảng viên được cơ sở cử đi giảng dạy, nghiên cứu khoa học ở nước ngoài.

### Các cột

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| ID | INT | ID bản ghi |
| MaCanBo | VARCHAR(20) | CCCD/CMND/Hộ chiếu của cán bộ |
| HinhThucThamGia | VARCHAR | Hình thức tham gia |
| QuocGiaDen | VARCHAR | Quốc gia đến |
| TenCoSoGiaoDucNuocNgoai | VARCHAR(500) | Tên cơ sở giáo dục tham gia ở nước ngoài |
| ThoiGianBatDau | VARCHAR | Thời gian bắt đầu |
| ThoiGianKetThuc | VARCHAR | Thời gian kết thúc |

```sql
SELECT * FROM V_GiangVienDuocCuDiGiangDayNCKH 
```

---

## VIII. [V_HoiThaoHoiNghi](../views/V_HoiThaoHoiNghi.sql)

Hiển thị danh sách hội nghị quốc tế.

### Các cột

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| ID | INT | ID bản ghi |
| MaHoiThaoHoiNghi | VARCHAR | Mã hội thảo/hội nghị |
| TenHoiNghiHoiThao | VARCHAR | Tên hội thảo/hội nghị |
| CoQuanCapPhep | VARCHAR | Cơ quan có thẩm quyền cấp phép |
| MucTieu | TEXT | Mục tiêu |
| SoLuongDaiBieu | INT | Số lượng đại biểu tham dự |
| SoLuongDaiBieuQuocTe | INT | Số đại biểu quốc tế tham dự |
| ThoiGianToChuc | VARCHAR | Thời gian tổ chức |
| DiaDiemToChuc | VARCHAR | Địa điểm tổ chức |
| NguonKinhPhi | VARCHAR | Nguồn kinh phí |
| DonViChuTri | VARCHAR | Đơn vị chủ trì |


```sql
SELECT * FROM V_HoiThaoHoiNghi 
```

---

## IX. [V_ThoaThuanHopTacQuocTe](../views/V_ThoaThuanHopTacQuocTe.sql)

Hiển thị danh sách thỏa thuận hợp tác quốc tế.

### Các cột

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| ID | INT | ID bản ghi |
| MaThoaThuan | VARCHAR | Mã thỏa thuận |
| TenThoaThuan | VARCHAR | Tên thỏa thuận |
| NoiDungTomTat | TEXT | Nội dung tóm tắt |
| TenToChucCaNhanHopTac | VARCHAR | Tên tổ chức/cá nhân hợp tác |
| NgayKyKet | VARCHAR | Ngày ký kết |
| SoVanBanKyKet | VARCHAR | Số văn bản ký kết |
| QuocGiaHopTac | VARCHAR | Quốc gia hợp tác |
| NgayHetHan | VARCHAR | Ngày tháng năm hết hạn |


```sql
SELECT * FROM V_ThoaThuanHopTacQuocTe 
```

---

## X. [V_DeAnDuAnChuongTrinh](../views/V_DeAnDuAnChuongTrinh.sql)

Hiển thị danh sách đề án, dự án, chương trình hợp tác quốc tế.

### Các cột

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| ID | INT | ID bản ghi |
| MaDeAn | VARCHAR | Mã đề án/dự án/chương trình |
| TenDeAn | VARCHAR | Tên đề án/dự án/chương trình |
| NoiDungTomTat | TEXT | Nội dung tóm tắt |
| MucTieu | TEXT | Mục tiêu |
| ThoiGianHopTacTu | VARCHAR | Thời gian bắt đầu hợp tác |
| ThoiGianHopTacDen | VARCHAR | Thời gian kết thúc hợp tác |
| TongKinhPhi | DECIMAL | Tổng kinh phí |
| NguonKinhPhi | VARCHAR | Nguồn kinh phí |

```sql
SELECT * FROM V_DeAnDuAnChuongTrinh 
```