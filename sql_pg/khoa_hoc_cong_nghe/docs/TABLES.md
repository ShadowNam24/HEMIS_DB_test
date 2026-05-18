# Tables PostgreSQL - Module Khoa học công nghệ

Tài liệu mô tả chi tiết 11 bảng PostgreSQL trong module Khoa học công nghệ.

> [!NOTE]
> Tất cả các bảng đều có khóa chính là `ID` (SERIAL) và các trường audit `CreatedAt`, `UpdatedAt`.

---

## Tổng quan Tables

| # | Bảng | Sheet | Mô tả |
|---|------|-------|-------|
| 1 | [NhiemVuKHCN](#i-nhiemvukhcn) | TT | Nhiệm vụ khoa học công nghệ |
| 2 | [TaiSanTriTue](#ii-taisantritue) | TSTT | Tài sản trí tuệ |
| 3 | [ChuyenGiaoCongNgheVaDaoTao](#iii-chuyengiaocongnghevadaotao) | CGDT | Chuyển giao công nghệ và đào tạo |
| 4 | [BaiBaoKhoaHoc](#iv-baibaokhoahoc) | BBKH | Bài báo khoa học đã công bố |
| 5 | [SachDaXuatBan](#v-sachdaxuatban) | SXB | Sách đã xuất bản |
| 6 | [HoatDongBaoVeMoiTruong](#vi-hoatdongbaovemoitruong) | HDBVMT | Hoạt động bảo vệ môi trường |
| 7 | [GiaiThuongKHCN](#vii-giaithuongkhcn) | GTKH | Giải thưởng khoa học công nghệ |
| 8 | [TapChiKhoaHoc](#viii-tapchikhoahoc) | TCKH | Tạp chí khoa học |
| 9 | [NhomNghienCuuManh](#ix-nhomnghiencuumanh) | NNCM | Nhóm nghiên cứu mạnh |
| 10 | [DoanhNghiepKHCN](#x-doanhnghiepkhcn) | DNKH | Doanh nghiệp khoa học công nghệ |
| 11 | [DoiTuongThamGiaKHCN](#xi-doituongthamgiakhcn) | CBTG | Danh sách đối tượng tham gia |

---

## I. [NhiemVuKHCN](../tables/NhiemVuKHCN.sql)

Lưu trữ thông tin nhiệm vụ khoa học công nghệ.

### Cấu trúc

| Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|-----|------|-----------|------------|-------|
| **ID** | SERIAL | **PK** | | ID tự tăng |
| MaNhiemVu | VARCHAR(36) | NOT NULL, UNIQUE | | Mã nhiệm vụ |
| TenNhiemVu | VARCHAR(255) | NOT NULL | | Tên nhiệm vụ |
| MaCapQuanLy | VARCHAR(50) | NOT NULL | [`DM_PhanCapNhiemVuKHCN(Ma)`](../../danh_muc/tables/DM_PhanCapNhiemVuKHCN.sql) | Cấp quản lý nhiệm vụ |
| MaCoQuanChuQuan | VARCHAR(50) | | [`DM_CoQuanChuQuan(Ma)`](../../danh_muc/tables/DM_CoQuanChuQuan.sql) | Cơ quan chủ quản |
| CoQuanChuTri | VARCHAR(255) | | | Cơ quan chủ trì |
| NguoiChuTri | VARCHAR(255) | | | Người chủ trì |
| MaPhanLoaiNhiemVu | VARCHAR(50) | NOT NULL | [`DM_PhanLoaiNhiemVuKHCN(Ma)`](../../danh_muc/tables/DM_PhanLoaiNhiemVuKHCN.sql) | Phân loại nhiệm vụ |
| ThuocNhiemVu | VARCHAR(255) | | | Thuộc nhiệm vụ |
| MaLinhVucNghienCuu | INT | | [`DM_LinhVucNghienCuu(Ma)`](../../danh_muc/tables/DM_LinhVucNghienCuu.sql) | Lĩnh vực nghiên cứu khoa học |
| TongKinhPhi | NUMERIC | | | Tổng kinh phí của nhiệm vụ |
| MaNguonKinhPhi | VARCHAR(50) | | [`DM_NguonKinhPhiKHCN(Ma)`](../../danh_muc/tables/DM_NguonKinhPhiKHCN.sql) | Nguồn kinh phí |
| ThoiGianBatDau | DATE | NOT NULL | | Thời gian bắt đầu |
| ThoiGianKetThuc | DATE | | | Thời gian kết thúc |
| DanhGiaKetQua | VARCHAR(500) | | | Đánh giá kết quả nhiệm vụ |
| SanPhamChinh | VARCHAR(500) | | | Sản phẩm chính của nhiệm vụ |
| MaTinhTrangNhiemVu | VARCHAR(50) | | [`DM_TinhTrangNhiemVuKHCN(Ma)`](../../danh_muc/tables/DM_TinhTrangNhiemVuKHCN.sql) | Tình trạng của nhiệm vụ |

### Indexes

- `IX_NhiemVu_MaCapQuanLy`
- `IX_NhiemVu_MaCoQuanChuQuan`
- `IX_NhiemVu_MaPhanLoai`
- `IX_NhiemVu_MaLinhVuc`
- `IX_NhiemVu_MaNguonKinhPhi`
- `IX_NhiemVu_MaTinhTrang`

---

## II. [TaiSanTriTue](../tables/TaiSanTriTue.sql)

Lưu trữ thông tin tài sản trí tuệ.

### Cấu trúc

| Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|-----|------|-----------|------------|-------|
| **ID** | SERIAL | **PK** | | ID tự tăng |
| MaGiaiPhapSangChe | VARCHAR(36) | NOT NULL, UNIQUE | | Mã giải pháp sáng chế |
| MaNhiemVuKHCN | VARCHAR(36) | | [`NhiemVuKHCN(MaNhiemVu)`](../tables/NhiemVuKHCN.sql) | Mã nhiệm vụ KHCN |
| TenTaiSanTriTue | VARCHAR(255) | NOT NULL | | Tên tài sản trí tuệ |
| ToChucCapBangGiayChungNhan | VARCHAR(255) | | | Tổ chức cấp bằng, giấy chứng nhận |
| MaLoaiTaiSanTriTue | VARCHAR(50) | | [`DM_LoaiTaiSanTriTue(Ma)`](../../danh_muc/tables/DM_LoaiTaiSanTriTue.sql) | Loại tài sản trí tuệ |
| NamDuocCapBang | INT | | | Năm được cấp bằng, giấy chứng nhận |
| ToChucCapBang | VARCHAR(255) | | | Tổ chức cấp bằng |
| SoBang | VARCHAR(50) | | | Số bằng |
| NgayCap | DATE | | | Ngày cấp |
| SoDon | VARCHAR(50) | | | Số đơn |
| NgayNopDon | DATE | | | Ngày nộp đơn |
| QuyetDinhCapBang | VARCHAR(255) | | | Quyết định cấp bằng, giấy chứng nhận |
| CongBoBang | VARCHAR(255) | | | Công bố bằng |
| IPC | VARCHAR(50) | | | IPC |
| ChuSoHuu | VARCHAR(255) | | | Chủ sở hữu |
| TacGiaSangChe | VARCHAR(255) | | | Tác giả sáng chế/giải pháp |
| TomTatNoiDung | TEXT | | | Tóm tắt nội dung tài sản trí tuệ |
| NguoiChuTri | VARCHAR(255) | | | Người chủ trì |
| NamDuocChapNhanDonHopLe | INT | | | Năm được chấp nhận đơn hợp lệ (trường hợp chưa được cấp bằng) |

### Indexes

- `IX_TaiSan_MaNhiemVu`
- `IX_TaiSan_MaLoai`

---

## III. [ChuyenGiaoCongNgheVaDaoTao](../tables/ChuyenGiaoCongNgheVaDaoTao.sql)

Lưu trữ thông tin chuyển giao công nghệ và đào tạo.

### Cấu trúc

| Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|-----|------|-----------|------------|-------|
| **ID** | SERIAL | **PK** | | ID tự tăng |
| MaSoHopDong | VARCHAR(36) | NOT NULL, UNIQUE | | Mã số hợp đồng |
| MaNhiemVuKHCN | VARCHAR(36) | | [`NhiemVuKHCN(MaNhiemVu)`](../tables/NhiemVuKHCN.sql) | Mã nhiệm vụ KHCN |
| Ten | VARCHAR(255) | NOT NULL | | Tên |
| TenDuAn | VARCHAR(255) | NOT NULL | | Tên dự án |
| TongChiPhiThucHien | NUMERIC | | | Tổng chi phí thực hiện |
| TongThoiGianThucHien | INT | | | Tổng thời gian thực hiện |
| GiaTriHopDong | NUMERIC | | | Giá trị hợp đồng |
| MaHinhThucChuyenGiao | VARCHAR(50) | | [`DM_HinhThucChuyenGiaoCongNghe(Ma)`](../../danh_muc/tables/DM_HinhThucChuyenGiaoCongNghe.sql) | Hình thức chuyển giao công nghệ |
| PhuongThucChuyenGiao | VARCHAR(255) | | | Phương thức chuyển giao công nghệ |
| ChuSoHuu | VARCHAR(255) | | | Chủ sở hữu |
| DonViChuTri | VARCHAR(255) | | | Đơn vị chủ trì |
| DonViPhoiHop | VARCHAR(255) | | | Đơn vị phối hợp |
| DonViNhanChuyenGiao | VARCHAR(255) | | | Đơn vị nhận chuyển giao |
| TomTat | TEXT | | | Tóm tắt |
| MaNganhKinhTe | VARCHAR(50) | | [`DM_NganhKinhTe(Ma)`](../../danh_muc/tables/DM_NganhKinhTe.sql) | Ngành kinh tế |
| MaTrangThaiHopDong | VARCHAR(50) | | [`DM_TrangThaiHopDong(Ma)`](../../danh_muc/tables/DM_TrangThaiHopDong.sql) | Tình trạng hợp đồng |
| MaLinhVucNghienCuu | INT | | [`DM_LinhVucNghienCuu(Ma)`](../../danh_muc/tables/DM_LinhVucNghienCuu.sql) | Lĩnh vực nghiên cứu khoa học |
| SoNguoiDuocDaoTao | INT | | | Số người được đào tạo chuyển giao công nghệ |

### Indexes

- `IX_ChuyenGiao_MaNhiemVu`
- `IX_ChuyenGiao_HinhThuc`
- `IX_ChuyenGiao_NganhKinhTe`
- `IX_ChuyenGiao_TrangThai`
- `IX_ChuyenGiao_LinhVuc`

---

## IV. [BaiBaoKhoaHoc](../tables/BaiBaoKhoaHoc.sql)

Lưu trữ thông tin bài báo khoa học đã công bố.

### Cấu trúc

| Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|-----|------|-----------|------------|-------|
| **ID** | SERIAL | **PK** | | ID tự tăng |
| MaBaiBao | VARCHAR(36) | NOT NULL, UNIQUE | | Mã bài báo khoa học |
| MaNhiemVuKHCN | VARCHAR(36) | | [`NhiemVuKHCN(MaNhiemVu)`](../tables/NhiemVuKHCN.sql) | Mã nhiệm vụ KHCN |
| TenBaiBao | VARCHAR(500) | NOT NULL | | Tên bài báo khoa học |
| TenTapChi | VARCHAR(500) | | | Tên tạp chí |
| MaTapChiTrongNuoc | VARCHAR(50) | | [`DM_TapChiTrongNuoc(Ma)`](../../danh_muc/tables/DM_TapChiTrongNuoc.sql) | Tạp chí trong nước |
| MaTapChiQuocTe | VARCHAR(50) | | [`DM_TapChiKhoaHocQuocTe(Ma)`](../../danh_muc/tables/DM_TapChiKhoaHocQuocTe.sql) | Tạp chí quốc tế |
| MaXepHangQ | VARCHAR(50) | | [`DM_XepHangQ(Ma)`](../../danh_muc/tables/DM_XepHangQ.sql) | Xếp hạng Q |
| MaPhanLoaiBaiBao | VARCHAR(50) | NOT NULL | [`DM_PhanLoaiBaiBaoKhoaHoc(Ma)`](../../danh_muc/tables/DM_PhanLoaiBaiBaoKhoaHoc.sql) | Phân loại bài báo |
| GhiChuDuongDan | VARCHAR(500) | | | Ghi chú đường dẫn bài báo |
| TapSo | INT | | | Tập số |
| Trang | INT | | | Trang |
| NamCongBo | INT | NOT NULL | | Năm công bố |

### Indexes

- `IX_BaiBao_MaNhiemVu`
- `IX_BaiBao_TapChiTN`
- `IX_BaiBao_TapChiQT`
- `IX_BaiBao_XepHangQ`
- `IX_BaiBao_PhanLoai`

---

## V. [SachDaXuatBan](../tables/SachDaXuatBan.sql)

Lưu trữ thông tin sách đã xuất bản.

### Cấu trúc

| Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|-----|------|-----------|------------|-------|
| **ID** | SERIAL | **PK** | | ID tự tăng |
| MaSach | VARCHAR(36) | NOT NULL, UNIQUE | | Mã sách |
| MaNhiemVuKHCN | VARCHAR(36) | | [`NhiemVuKHCN(MaNhiemVu)`](../tables/NhiemVuKHCN.sql) | Mã nhiệm vụ KHCN |
| TenSach | VARCHAR(255) | NOT NULL | | Tên sách |
| MaLoaiSach | VARCHAR(50) | NOT NULL | [`DM_LoaiSachTapChi(Ma)`](../../danh_muc/tables/DM_LoaiSachTapChi.sql) | Loại sách |
| MaChuanISBN | VARCHAR(50) | | | Mã chuẩn ISBN |
| SoTrang | INT | | | Số trang |
| NhaXuatBan | VARCHAR(255) | | | Nhà xuất bản |
| NamXuatBan | INT | | | Năm xuất bản |
| NamViet | INT | | | Năm viết |
| MaDangTaiLieu | VARCHAR(50) | | [`DM_TaiLieu(Ma)`](../../danh_muc/tables/DM_TaiLieu.sql) | Dạng tài liệu |

### Indexes

- `IX_Sach_MaNhiemVu`
- `IX_Sach_LoaiSach`
- `IX_Sach_DangTaiLieu`

---

## VI. [HoatDongBaoVeMoiTruong](../tables/HoatDongBaoVeMoiTruong.sql)

Lưu trữ thông tin hoạt động bảo vệ môi trường.

### Cấu trúc

| Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|-----|------|-----------|------------|-------|
| **ID** | SERIAL | **PK** | | ID tự tăng |
| MaNhiemVuBVMT | VARCHAR(36) | NOT NULL, UNIQUE | | Mã nhiệm vụ BVMT |

| TenNhiemVuBVMT | VARCHAR(255) | NOT NULL | | Tên nhiệm vụ BVMT |
| MaCapQuanLy | VARCHAR(50) | | [`DM_PhanCapNhiemVuKHCN(Ma)`](../../danh_muc/tables/DM_PhanCapNhiemVuKHCN.sql) | Cấp quản lý nhiệm vụ |
| MaCoQuanChuQuan | VARCHAR(50) | | [`DM_CoQuanChuQuan(Ma)`](../../danh_muc/tables/DM_CoQuanChuQuan.sql) | Cơ quan chủ quản |
| CoQuanChuTri | VARCHAR(255) | | | Cơ quan chủ trì |
| MaLoaiNhiemVu | VARCHAR(50) | | [`DM_LoaiNhiemVuBaoVeMoiTruong(Ma)`](../../danh_muc/tables/DM_LoaiNhiemVuBaoVeMoiTruong.sql) | Loại nhiệm vụ |
| TongKinhPhi | NUMERIC | | | Tổng kinh phí của nhiệm vụ |
| MaNguonKinhPhi | VARCHAR(50) | | [`DM_NguonKinhPhiKHCN(Ma)`](../../danh_muc/tables/DM_NguonKinhPhiKHCN.sql) | Nguồn kinh phí |
| ThoiGianBatDau | DATE | | | Thời gian bắt đầu |
| ThoiGianKetThuc | DATE | | | Thời gian kết thúc |
| DanhGiaKetQua | VARCHAR(50) | | | Đánh giá kết quả nhiệm vụ |
| SanPhamChinh | VARCHAR(500) | | | Sản phẩm chính của nhiệm vụ |
| DonViLuuTru | VARCHAR(255) | | | Đơn vị thực hiện lưu trữ sản phẩm |
| MaTinhTrangNhiemVu | VARCHAR(50) | | [`DM_TinhTrangNhiemVuKHCN(Ma)`](../../danh_muc/tables/DM_TinhTrangNhiemVuKHCN.sql) | Tình trạng của nhiệm vụ |

### Indexes

- `IX_BVMT_NhiemVu`
- `IX_BVMT_PhanCap`
- `IX_BVMT_CoQuanChuQuan`
- `IX_BVMT_LoaiNhiemVu`
- `IX_BVMT_NguonKinhPhi`
- `IX_BVMT_TinhTrang`

---

## VII. [GiaiThuongKHCN](../tables/GiaiThuongKHCN.sql)

Lưu trữ thông tin giải thưởng khoa học công nghệ.

### Cấu trúc

| Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|-----|------|-----------|------------|-------|
| **ID** | SERIAL | **PK** | | ID tự tăng |
| MaGiaiThuong | VARCHAR(36) | NOT NULL, UNIQUE | | Mã giải thưởng |
| MaLoaiGiaiThuong | VARCHAR(50) | NOT NULL | [`DM_LoaiGiaiThuongKHCN(Ma)`](../../danh_muc/tables/DM_LoaiGiaiThuongKHCN.sql) | Loại giải thưởng |
| CoQuanToChuc | VARCHAR(255) | | | Cơ quan tổ chức Giải thưởng |
| TenDeTaiCongTrinh | VARCHAR(255) | | | Tên đề tài, công trình được trao giải |
| TenDonViDuocTraoGiai | VARCHAR(255) | | | Tên đơn vị được trao giải |
| MaMucGiaiThuong | VARCHAR(50) | | [`DM_MucGiaiThuongKHCN(Ma)`](../../danh_muc/tables/DM_MucGiaiThuongKHCN.sql) | Mức giải thưởng |
| QuyetDinhCapBangKhen | VARCHAR(255) | | | Quyết định cấp bằng khen, giấy khen |
| CoQuanBanHanhQuyetDinh | VARCHAR(255) | | | Cơ quan/ tổ chức ban hành quyết định |

### Indexes

- `IX_GiaiThuong_Loai`
- `IX_GiaiThuong_Muc`

---

## VIII. [TapChiKhoaHoc](../tables/TapChiKhoaHoc.sql)

Lưu trữ thông tin tạp chí khoa học.

### Cấu trúc

| Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|-----|------|-----------|------------|-------|
| **ID** | SERIAL | **PK** | | ID tự tăng |
| MaTapChi | VARCHAR(36) | NOT NULL, UNIQUE | | Mã tạp chí |
| TenTapChiTiengViet | VARCHAR(255) | NOT NULL | | Tên tạp chí Tiếng Việt |
| TenTapChiTiengAnh | VARCHAR(255) | | | Tên tạp chí Tiếng Anh |
| MaChuanISSN | VARCHAR(50) | | | Mã chuẩn ISSN/ e-ISSN |
| MaLinhVucXuatBan | INT | | [`DM_LinhVucNghienCuu(Ma)`](../../danh_muc/tables/DM_LinhVucNghienCuu.sql) | Lĩnh vực xuất bản |
| MaXepLoaiTapChi | VARCHAR(50) | | [`DM_TapChiTrongNuoc(Ma)`](../../danh_muc/tables/DM_TapChiTrongNuoc.sql) | Xếp loại Tạp chí |
| SoBaiBaoNam | INT | | | Số bài báo/năm |
| NamPhatHanh | INT | | | Năm phát hành |

### Indexes

- `IX_TapChi_LinhVuc`
- `IX_TapChi_XepLoai`

---

## IX. [NhomNghienCuuManh](../tables/NhomNghienCuuManh.sql)

Lưu trữ thông tin nhóm nghiên cứu mạnh.

### Cấu trúc

| Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|-----|------|-----------|------------|-------|
| **ID** | SERIAL | **PK** | | ID tự tăng |
| MaNhomNghienCuuManh | VARCHAR(36) | NOT NULL, UNIQUE | | Mã nhóm nghiên cứu mạnh |
| TenNhomNghienCuuManh | VARCHAR(255) | NOT NULL | | Tên nhóm nghiên cứu mạnh |
| SoQuyetDinhThanhLap | VARCHAR(50) | | | Số quyết định thành lập |
| ToChucBanHanh | VARCHAR(255) | | | Tổ chức ban hành quyết định |
| NgayThangNamQuyetDinh | DATE | | | Ngày tháng năm quyết định |
| CacNhiemVuKHCN | VARCHAR(500) | | | Các nhiệm vụ KHCN |
| TomTatKetQua | VARCHAR(500) | | | Tóm tắt kết quả đạt được |

### Indexes

Không có indexes bổ sung

---

## X. [DoanhNghiepKHCN](../tables/DoanhNghiepKHCN.sql)

Lưu trữ thông tin doanh nghiệp khoa học công nghệ.

### Cấu trúc

| Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|-----|------|-----------|------------|-------|
| **ID** | SERIAL | **PK** | | ID tự tăng |
| MaDoanhNghiep | VARCHAR(36) | NOT NULL, UNIQUE | | Mã doanh nghiệp |
| TenDoanhNghiep | VARCHAR(255) | NOT NULL | | Tên doanh nghiệp |
| MaHinhThuc | VARCHAR(50) | | [`DM_HinhThucDoanhNghiepKHCN(Ma)`](../../danh_muc/tables/DM_HinhThucDoanhNghiepKHCN.sql) | Hình thức |
| DiaDiemThanhLap | VARCHAR(255) | | | Địa điểm thành lập |
| QuyMoDauTu | NUMERIC | | | Quy mô đầu tư |
| KinhPhiGopVonTuTSTT | NUMERIC | | | Kinh phí góp vốn từ tài sản trí tuệ |
| TyLeGopVonCuaCSGDDH | NUMERIC | | | Tỷ lệ góp vốn của cơ sở giáo dục đại học (%) |

### Indexes

- `IX_DoanhNghiep_HinhThuc`

---

## XI. [DoiTuongThamGiaKHCN](../tables/DoiTuongThamGiaKHCN.sql)

Lưu trữ danh sách đối tượng tham gia khoa học công nghệ.

### Cấu trúc

| Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|-----|------|-----------|------------|-------|
| **ID** | SERIAL | **PK** | | ID tự tăng |
| MaLoaiThamGia | VARCHAR(50) | NOT NULL | [`DM_LoaiThamGiaKHCN(Ma)`](../../danh_muc/tables/DM_LoaiThamGiaKHCN.sql) | Loại tham gia |
| MaLoaiThamGiaChiTiet | VARCHAR(50) | NOT NULL | | Mã loại tham gia |
| MaDoiTuongThamGia | VARCHAR(50) | NOT NULL | | Mã đối tượng tham gia |
| MaVaiTro | VARCHAR(50) | NOT NULL | [`DM_VaiTroThamGia(Ma)`](../../danh_muc/tables/DM_VaiTroThamGia.sql) | Vai trò |
| MaPhanLoai | VARCHAR(50) | NOT NULL | [`DM_PhanLoaiDoiTuongKHCN(Ma)`](../../danh_muc/tables/DM_PhanLoaiDoiTuongKHCN.sql) | Phân loại |

### Indexes

- `IX_DoiTuong_LoaiThamGia`
- `IX_DoiTuong_VaiTro`
- `IX_DoiTuong_PhanLoai`
- `IX_DoiTuong_MaDoiTuong`
