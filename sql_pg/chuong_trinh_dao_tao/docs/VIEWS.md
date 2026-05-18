# Views PostgreSQL - Module Chương trình đào tạo

Tài liệu mô tả các PostgreSQL Views để đọc và hiển thị dữ liệu chương trình đào tạo.

> [!NOTE]
> Tất cả Views đều hiển thị dữ liệu như file import mẫu (excel).

---

## Tổng quan Views

| # | View | Sheet | Mô tả |
|---|------|-------|-------|
| 1 | [V_ChuongTrinhDaoTao](#i-v_chuongtrinhdaotao) | CTDT | Chương trình đào tạo |
| 2 | [V_NamApDung](#ii-v_namapdung) | NAD | Danh sách đào tạo năm áp dụng |
| 3 | [V_QuyetDinhCapPhep](#iii-v_quyetdinhcapphep) | CPCT | Quyết định cấp phép chương trình chỉ dùng cho chương trình nước ngoài |
| 4 | [V_ThongTinKiemDinh_CTDT](#iv-v_thongtinkiemdinh_ctdt) | TTKD | Thông tin kiểm định của chương trình |
| 5 | [V_GiaHan](#v-v_giahan) | GH | Danh sách gia hạn chương trình đào tạo |
| 6 | [V_NgonNguGiangDay](#vi-v_ngonngugiangday) | NN | Danh sách ngôn ngữ giảng dạy |

---

## I. [V_ChuongTrinhDaoTao](../views/V_ChuongTrinhDaoTao.sql)

Hiển thị chương trình đào tạo.

```sql
SELECT * FROM V_ChuongTrinhDaoTao;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | MaNganhDaoTao | VARCHAR | Mã ngành đào tạo |
| 3 | MaChuongTrinhDaoTao | VARCHAR | Mã chương trình đào tạo |
| 4 | TenChuongTrinh | VARCHAR | Tên chương trình |
| 5 | TenChuongTrinhTiengAnh | VARCHAR | Tên chương trình bằng tiếng Anh |
| 6 | NamBatDauTuyenSinh | INT | Năm bắt đầu tuyển sinh |
| 7 | TenCoSoDaoTaoNuocNgoai | VARCHAR | Tên cơ sở đào tạo nước ngoài |
| 8 | LoaiChuongTrinhDaoTao | VARCHAR | Loại chương trình đào tạo |
| 9 | HinhThucDaoTao | VARCHAR | Hình thức đào tạo |
| 10 | LoaiChuongTrinhLienKetDaoTao | VARCHAR | Loại chương trình liên kết đào tạo |
| 11 | DiaDiemDaoTao | VARCHAR | Địa điểm đào tạo |
| 12 | HocCheDaoTao | VARCHAR | Học chế đào tạo |
| 13 | QuocGiaTruSoChinh | VARCHAR | Quốc gia của trường nước ngoài đặt trụ sở chính |
| 14 | NgayBanHanhChuanDauRa | VARCHAR | Ngày tháng năm ban hành Chuẩn đầu ra |
| 15 | TrinhDoDaoTao | VARCHAR | Trình độ đào tạo |
| 16 | ThoiGianDaoTaoChuan | INT | Thời gian đào tạo chuẩn |
| 17 | ChuanDauRa | TEXT | Chuẩn đầu ra |
| 18 | DonViCapBang | VARCHAR | Đơn vị cấp bằng |
| 19 | CacLoaiChungChiChapThuan | VARCHAR | Các loại chứng chỉ được chấp thuận cho chương trình |
| 20 | DonViThucHienChuongTrinh | VARCHAR | Đơn vị thực hiện chương trình |
| 21 | TrangThaiChuongTrinh | VARCHAR | Trạng thái chương trình |
| 22 | ChuanDauRaNgoaiNgu | TEXT | Chuẩn đầu ra ngoại ngữ |
| 23 | ChuanDauRaTinHoc | TEXT | Chuẩn đầu ra tin học |
| 24 | HocPhiTaiVietNam | DECIMAL | Học phí tại Việt Nam |
| 25 | HocPhiTaiNuocNgoai | DECIMAL | Học phí tại nước ngoài |

---

## II. [V_NamApDung](../views/V_NamApDung.sql)

Hiển thị danh sách đào tạo năm áp dụng.

```sql
SELECT * FROM V_NamApDung;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | TenChuongTrinhDaoTao | VARCHAR | Tên chương trình đào tạo |
| 3 | MaChuongTrinhDaoTao | VARCHAR | Mã chương trình đào tạo |
| 4 | MaChuongTrinhNamApDung | VARCHAR | Mã chương trình theo năm áp dụng |
| 5 | SoTinChiToiThieuTotNghiep | INT | Số tín chỉ tối thiểu tốt nghiệp |
| 6 | TongHocPhiToanKhoa | DECIMAL | Tổng học phí toàn khóa |
| 7 | NamApDung | INT | Năm áp dụng |
| 8 | ChiTieuTuyenSinhHangNam | INT | Chỉ tiêu tuyển sinh hằng năm |

---

## III. [V_QuyetDinhCapPhep](../views/V_QuyetDinhCapPhep.sql)

Hiển thị quyết định cấp phép chương trình đào tạo chỉ dùng cho chương trình nước ngoài.

```sql
SELECT * FROM V_QuyetDinhCapPhep;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | TenChuongTrinhDaoTao | VARCHAR | Tên chương trình đào tạo |
| 3 | MaChuongTrinhDaoTao | VARCHAR | Mã chương trình đào tạo |
| 4 | LoaiQuyetDinh | VARCHAR | Loại quyết định |
| 5 | SoQuyetDinh | VARCHAR | Số quyết định/văn bản phê duyệt |
| 6 | NgayBanHanhQuyetDinh | VARCHAR | Ngày tháng năm ban hành quyết định/văn bản phê duyệt |
| 7 | HinhThucDaoTao | VARCHAR | Hình thức đào tạo |

---

## IV. [V_ThongTinKiemDinh_CTDT](../views/V_ThongTinKiemDinh.sql)

Hiển thị thông tin kiểm định của chương trình.

```sql
SELECT * FROM V_ThongTinKiemDinh_CTDT;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | TenChuongTrinhDaoTao | VARCHAR | Tên chương trình đào tạo |
| 3 | MaChuongTrinhDaoTao | VARCHAR | Mã chương trình đào tạo |
| 4 | ToChucKiemDinh | VARCHAR | Tổ chức kiểm định |
| 5 | KetQuaKiemDinh | VARCHAR | Kết quả kiểm định |
| 6 | SoQuyetDinh | VARCHAR | Số quyết định |
| 7 | NgayCapChungNhanKiemDinh | VARCHAR | Ngày tháng năm cấp chứng nhận kiểm định |
| 8 | ThoiHanKiemDinh | VARCHAR | Thời hạn kiểm định |

---

## V. [V_GiaHan](../views/V_GiaHan.sql)

Hiển thị danh sách gia hạn chương trình đào tạo.

```sql
SELECT * FROM V_GiaHan;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | TenChuongTrinhDaoTao | VARCHAR | Tên chương trình đào tạo |
| 3 | MaChuongTrinhDaoTao | VARCHAR | Mã chương trình đào tạo |
| 4 | SoQuyetDinhGiaHan | VARCHAR | Số quyết định gia hạn |
| 5 | NgayBanHanhVanBanGiaHan | VARCHAR | Ngày ban hành văn bản gia hạn |
| 6 | GiaHanLanThu | INT | Gia hạn lần thứ |

---

## VI. [V_NgonNguGiangDay](../views/V_NgonNguGiangDay.sql)

Hiển thị danh sách ngôn ngữ giảng dạy.

```sql
SELECT * FROM V_NgonNguGiangDay;
```

### Các cột

| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | ID | INT | ID tự tăng |
| 2 | TenChuongTrinhDaoTao | VARCHAR | Tên chương trình đào tạo |
| 3 | MaChuongTrinhDaoTao | VARCHAR | Mã chương trình đào tạo |
| 4 | NgonNguGiangDay | VARCHAR | Ngôn ngữ giảng dạy |
| 5 | TrinhDoNgonNguDauVao | VARCHAR | Trình độ ngôn ngữ đầu vào |

---
*Cập nhật lần cuối: 18/01/2026*
