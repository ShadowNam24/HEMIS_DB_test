# Views PostgreSQL - Module Khoa học công nghệ

Tài liệu mô tả các PostgreSQL Views để đọc và hiển thị dữ liệu khoa học công nghệ.

> [!NOTE]
> Tất cả Views đều hiển thị dữ liệu như file import mẫu (excel).

---

## Tổng quan Views

| # | View | Sheet | Mô tả |
|---|------|-------|-------|
| 1 | [V_NhiemVuKHCN](#i-v_nhiemvukhcn) | TT | Nhiệm vụ khoa học công nghệ |
| 2 | [V_TaiSanTriTue](#ii-v_taisantritue) | TSTT | Tài sản trí tuệ |
| 3 | [V_ChuyenGiaoCongNgheVaDaoTao](#iii-v_chuyengiaocongnghevadaotao) | CGDT | Chuyển giao công nghệ và đào tạo |
| 4 | [V_BaiBaoKhoaHoc](#iv-v_baibaokhoahoc) | BBKH | Bài báo khoa học đã công bố |
| 5 | [V_SachDaXuatBan](#v-v_sachdaxuatban) | SXB | Sách đã xuất bản |
| 6 | [V_HoatDongBaoVeMoiTruong](#vi-v_hoatdongbaovemoitruong) | HDBVMT | Hoạt động bảo vệ môi trường |
| 7 | [V_GiaiThuongKHCN](#vii-v_giaithuongkhcn) | GTKH | Giải thưởng khoa học công nghệ |
| 8 | [V_TapChiKhoaHoc](#viii-v_tapchikhoahoc) | TCKH | Tạp chí khoa học |
| 9 | [V_NhomNghienCuuManh](#ix-v_nhomnghiencuumanh) | NNCM | Nhóm nghiên cứu mạnh |
| 10 | [V_DoanhNghiepKHCN](#x-v_doanhnghiepkhcn) | DNKH | Doanh nghiệp khoa học công nghệ |
| 11 | [V_DoiTuongThamGiaKHCN](#xi-v_doituongthamgiakhcn) | CBTG | Danh sách đối tượng tham gia |

---

## I. [V_NhiemVuKHCN](../views/V_NhiemVuKHCN.sql)

Hiển thị thông tin nhiệm vụ khoa học công nghệ.

```sql
SELECT * FROM V_NhiemVuKHCN;
```

### Các cột

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| MaNhiemVu | VARCHAR | Mã nhiệm vụ |
| TenNhiemVu | VARCHAR | Tên nhiệm vụ |
| CapQuanLyNhiemVu | VARCHAR | Cấp quản lý nhiệm vụ |
| CoQuanChuQuan | VARCHAR | Cơ quan chủ quản |
| CoQuanChuTri | VARCHAR | Cơ quan chủ trì |
| NguoiChuTri | VARCHAR | Người chủ trì |
| PhanLoaiNhiemVu | VARCHAR | Phân loại nhiệm vụ |
| ThuocNhiemVu | VARCHAR | Thuộc nhiệm vụ |
| LinhVucNghienCuuKhoaHoc | VARCHAR | Lĩnh vực nghiên cứu khoa học |
| TongKinhPhiCuaNhiemVu | NUMERIC | Tổng kinh phí của nhiệm vụ |
| NguonKinhPhi | VARCHAR | Nguồn kinh phí |
| ThoiGianBatDau | VARCHAR | Thời gian bắt đầu |
| ThoiGianKetThuc | VARCHAR | Thời gian kết thúc |
| DanhGiaKetQuaNhiemVu | VARCHAR | Đánh giá kết quả nhiệm vụ |
| SanPhamChinhCuaNhiemVu | VARCHAR | Sản phẩm chính của nhiệm vụ |
| TinhTrangCuaNhiemVu | VARCHAR | Tình trạng của nhiệm vụ |

---

## II. [V_TaiSanTriTue](../views/V_TaiSanTriTue.sql)

Hiển thị thông tin tài sản trí tuệ.

```sql
SELECT * FROM V_TaiSanTriTue;
```

### Các cột

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| MaNhiemVuKHCN | VARCHAR | Mã nhiệm vụ KHCN |
| MaGiaiPhapSangChe | VARCHAR | Mã giải pháp sáng chế |
| TenTaiSanTriTue | VARCHAR | Tên tài sản trí tuệ |
| ToChucCapBangGiayChungNhan | VARCHAR | Tổ chức cấp bằng, giấy chứng nhận |
| LoaiTaiSanTriTue | VARCHAR | Loại tài sản trí tuệ |
| NamDuocCapBangGiayChungNhan | VARCHAR | Năm được cấp bằng, giấy chứng nhận |
| ToChucCapBang | VARCHAR | Tổ chức cấp bằng |
| SoBang | VARCHAR | Số bằng |
| NgayCap | VARCHAR | Ngày cấp |
| SoDon | VARCHAR | Số đơn |
| NgayNopDon | VARCHAR | Ngày nộp đơn |
| QuyetDinhCapBangGiayChungNhan | VARCHAR | Quyết định cấp bằng, giấy chứng nhận |
| CongBoBang | VARCHAR | Công bố bằng |
| IPC | VARCHAR | IPC |
| ChuSoHuu | VARCHAR | Chủ sở hữu |
| TacGiaSangCheGiaiPhap | VARCHAR | Tác giả sáng chế/giải pháp |
| TomTatNoiDungTaiSanTriTue | TEXT | Tóm tắt nội dung tài sản trí tuệ |
| NguoiChuTri | VARCHAR | Người chủ trì |
| NamDuocChapNhanDonHopLe | VARCHAR | Năm được chấp nhận đơn hợp lệ |

---

## III. [V_ChuyenGiaoCongNgheVaDaoTao](../views/V_ChuyenGiaoCongNgheVaDaoTao.sql)

Hiển thị thông tin chuyển giao công nghệ và đào tạo.

```sql
SELECT * FROM V_ChuyenGiaoCongNgheVaDaoTao;
```

### Các cột

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| MaNhiemVuKHCN | VARCHAR | Mã nhiệm vụ KHCN |
| MaSoHopDong | VARCHAR | Mã số hợp đồng |
| Ten | VARCHAR | Tên |
| TongChiPhiThucHien | NUMERIC | Tổng chi phí thực hiện |
| TongThoiGianThucHien | INT | Tổng thời gian thực hiện |
| HinhThucChuyenGiaoCongNghe | VARCHAR | Hình thức chuyển giao công nghệ |
| PhuongThucChuyenGiaoCongNghe | VARCHAR | Phương thức chuyển giao công nghệ |
| ChuSoHuu | VARCHAR | Chủ sở hữu |
| DonViChuTri | VARCHAR | Đơn vị chủ trì |
| DonViPhoiHop | VARCHAR | Đơn vị phối hợp |
| DonViNhanChuyenGiao | VARCHAR | Đơn vị nhận chuyển giao |
| TomTat | TEXT | Tóm tắt |
| TenDuAn | VARCHAR | Tên dự án |
| GiaTriHopDong | NUMERIC | Giá trị hợp đồng |
| NganhKinhTe | VARCHAR | Ngành kinh tế |
| TinhTrangHopDong | VARCHAR | Tình trạng hợp đồng |
| SoNguoiDuocDaoTao | INT | Số người được đào tạo chuyển giao công nghệ |
| LinhVucNghienCuuKhoaHoc | VARCHAR | Lĩnh vực nghiên cứu khoa học |

---

## IV. [V_BaiBaoKhoaHoc](../views/V_BaiBaoKhoaHoc.sql)

Hiển thị thông tin bài báo khoa học đã công bố.

```sql
SELECT * FROM V_BaiBaoKhoaHoc;
```

### Các cột

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| MaNhiemVuKHCN | VARCHAR | Mã nhiệm vụ KHCN |
| MaBaiBaoKhoaHoc | VARCHAR | Mã bài báo khoa học |
| TenBaiBaoKhoaHoc | VARCHAR | Tên bài báo khoa học |
| TenTapChi | VARCHAR | Tên tạp chí |
| TapChiTrongNuoc | VARCHAR | Tạp chí trong nước |
| TapChiQuocTe | VARCHAR | Tạp chí quốc tế |
| XepHangQ | VARCHAR | Xếp hạng Q |
| GhiChuDuongDanBaiBao | VARCHAR | Ghi chú đường dẫn bài báo |
| TapSo | INT | Tập số |
| Trang | INT | Trang |
| NamCongBo | INT | Năm công bố |
| PhanLoaiBaiBao | VARCHAR | Phân loại bài báo |

---

## V. [V_SachDaXuatBan](../views/V_SachDaXuatBan.sql)

Hiển thị thông tin sách đã xuất bản.

```sql
SELECT * FROM V_SachDaXuatBan;
```

### Các cột

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| MaNhiemVuKHCN | VARCHAR | Mã nhiệm vụ KHCN |
| MaSach | VARCHAR | Mã sách |
| TenSach | VARCHAR | Tên sách |
| LoaiSach | VARCHAR | Loại sách |
| MaChuanISBN | VARCHAR | Mã chuẩn ISBN |
| SoTrang | INT | Số trang |
| NhaXuatBan | VARCHAR | Nhà xuất bản |
| NamXuatBan | INT | Năm xuất bản |
| NamViet | INT | Năm viết |
| DangTaiLieu | VARCHAR | Dạng tài liệu |

---

## VI. [V_HoatDongBaoVeMoiTruong](../views/V_HoatDongBaoVeMoiTruong.sql)

Hiển thị thông tin hoạt động bảo vệ môi trường.

```sql
SELECT * FROM V_HoatDongBaoVeMoiTruong;
```

### Các cột

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| TenNhiemVuBVMT | VARCHAR | Tên nhiệm vụ BVMT |
| CapQuanLyNhiemVu | VARCHAR | Cấp quản lý nhiệm vụ |
| CoQuanChuQuan | VARCHAR | Cơ quan chủ quản |
| CoQuanChuTri | VARCHAR | Cơ quan chủ trì |
| LoaiNhiemVu | VARCHAR | Loại nhiệm vụ |
| TongKinhPhiCuaNhiemVu | NUMERIC | Tổng kinh phí của nhiệm vụ |
| NguonKinhPhi | VARCHAR | Nguồn kinh phí |
| ThoiGianBatDau | VARCHAR | Thời gian bắt đầu |
| ThoiGianKetThuc | VARCHAR | Thời gian kết thúc |
| DanhGiaKetQuaNhiemVu | VARCHAR | Đánh giá kết quả nhiệm vụ |
| SanPhamChinhCuaNhiemVu | VARCHAR | Sản phẩm chính của nhiệm vụ |
| DonViThucHienLuuTru | VARCHAR | Đơn vị thực hiện lưu trữ sản phẩm |
| TinhTrangCuaNhiemVu | VARCHAR | Tình trạng của nhiệm vụ |

---

## VII. [V_GiaiThuongKHCN](../views/V_GiaiThuongKHCN.sql)

Hiển thị thông tin giải thưởng khoa học công nghệ.

```sql
SELECT * FROM V_GiaiThuongKHCN;
```

### Các cột

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| MaGiaiThuong | VARCHAR | Mã giải thưởng |
| LoaiGiaiThuong | VARCHAR | Loại giải thưởng |
| CoQuanToChuc | VARCHAR | Cơ quan tổ chức Giải thưởng |
| TenDeTaiCongTrinh | VARCHAR | Tên đề tài, công trình được trao giải |
| TenDonViDuocTraoGiai | VARCHAR | Tên đơn vị được trao giải |
| MucGiaiThuong | VARCHAR | Mức giải thưởng |
| QuyetDinhCapBangKhen | VARCHAR | Quyết định cấp bằng khen, giấy khen |
| CoQuanBanHanhQuyetDinh | VARCHAR | Cơ quan/ tổ chức ban hành quyết định |

---

## VIII. [V_TapChiKhoaHoc](../views/V_TapChiKhoaHoc.sql)

Hiển thị thông tin tạp chí khoa học.

```sql
SELECT * FROM V_TapChiKhoaHoc;
```

### Các cột

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| MaTapChi | VARCHAR | Mã tạp chí |
| TenTapChiTiengViet | VARCHAR | Tên tạp chí Tiếng Việt |
| TenTapChiTiengAnh | VARCHAR | Tên tạp chí Tiếng Anh |
| MaChuanISSNeISSN | VARCHAR | Mã chuẩn ISSN/ e-ISSN |
| LinhVucXuatBan | VARCHAR | Lĩnh vực xuất bản |
| XepLoaiTapChi | VARCHAR | Xếp loại Tạp chí |
| SoBaiBaoNam | INT | Số bài báo/năm |
| NamPhatHanh | INT | Năm phát hành |

---

## IX. [V_NhomNghienCuuManh](../views/V_NhomNghienCuuManh.sql)

Hiển thị thông tin nhóm nghiên cứu mạnh.

```sql
SELECT * FROM V_NhomNghienCuuManh;
```

### Các cột

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| MaNhomNghienCuuManh | VARCHAR | Mã nhóm nghiên cứu mạnh |
| TenNhomNghienCuuManh | VARCHAR | Tên nhóm nghiên cứu mạnh |
| SoQuyetDinhThanhLap | VARCHAR | Số quyết định thành lập |
| ToChucBanHanh | VARCHAR | Tổ chức ban hành quyết định |
| NgayThangNamQuyetDinh | VARCHAR | Ngày tháng năm quyết định |
| CacNhiemVuKHCN | VARCHAR | Các nhiệm vụ KHCN |
| TomTatKetQuaDatDuoc | VARCHAR | Tóm tắt kết quả đạt được |

---

## X. [V_DoanhNghiepKHCN](../views/V_DoanhNghiepKHCN.sql)

Hiển thị thông tin doanh nghiệp khoa học công nghệ.

```sql
SELECT * FROM V_DoanhNghiepKHCN;
```

### Các cột

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| MaDoanhNghiep | VARCHAR | Mã doanh nghiệp |
| TenDoanhNghiep | VARCHAR | Tên doanh nghiệp |
| HinhThuc | VARCHAR | Hình thức |
| DiaDiemThanhLap | VARCHAR | Địa điểm thành lập |
| QuyMoDauTu | NUMERIC | Quy mô đầu tư |
| KinhPhiGopVonTuTSTT | NUMERIC | Kinh phí góp vốn từ tài sản trí tuệ |
| TyLeGopVonCuaCSGDDH | NUMERIC | Tỷ lệ góp vốn của cơ sở giáo dục đại học (%) |

---

## XI. [V_DoiTuongThamGiaKHCN](../views/V_DoiTuongThamGiaKHCN.sql)

Hiển thị danh sách đối tượng tham gia khoa học công nghệ.

```sql
SELECT * FROM V_DoiTuongThamGiaKHCN;
```

### Các cột

| Cột | Kiểu | Mô tả |
|-----|------|-------|
| ID | INT | ID |
| LoaiThamGia | VARCHAR | Loại tham gia |
| MaLoaiThamGia | VARCHAR | Mã loại tham gia |
| MaDoiTuongThamGia | VARCHAR | Mã đối tượng tham gia |
| VaiTro | VARCHAR | Vai trò |
| PhanLoai | VARCHAR | Phân loại |
