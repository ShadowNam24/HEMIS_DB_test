# Functions Import PostgreSQL - Module Khoa học công nghệ

Tài liệu chi tiết về các hàm Import dữ liệu cho module Khoa học công nghệ.

## Tổng quan

| # | Function | Sheet | Mô tả |
|---|----------|-------|-------|
| 1 | [FN_Import_NhiemVuKHCN](#i-fn_import_nhiemvukhcn) | TT | Import nhiệm vụ khoa học công nghệ |
| 2 | [FN_Import_TaiSanTriTue](#ii-fn_import_taisantritue) | TSTT | Import tài sản trí tuệ |
| 3 | [FN_Import_ChuyenGiaoCongNgheVaDaoTao](#iii-fn_import_chuyengiaocongnghevadaotao) | CGDT | Import chuyển giao công nghệ và đào tạo |
| 4 | [FN_Import_BaiBaoKhoaHoc](#iv-fn_import_baibaokhoahoc) | BBKH | Import bài báo khoa học đã công bố |
| 5 | [FN_Import_SachDaXuatBan](#v-fn_import_sachdaxuatban) | SXB | Import sách đã xuất bản |
| 6 | [FN_Import_HoatDongBaoVeMoiTruong](#vi-fn_import_hoatdongbaovemoitruong) | HDBVMT | Import hoạt động bảo vệ môi trường |
| 7 | [FN_Import_GiaiThuongKHCN](#vii-fn_import_giaithuongkhcn) | GTKH | Import giải thưởng khoa học công nghệ |
| 8 | [FN_Import_TapChiKhoaHoc](#viii-fn_import_tapchikhoahoc) | TCKH | Import tạp chí khoa học |
| 9 | [FN_Import_NhomNghienCuuManh](#ix-fn_import_nhomnghiencuumanh) | NNCM | Import nhóm nghiên cứu mạnh |
| 10 | [FN_Import_DoanhNghiepKHCN](#x-fn_import_doanhnghiepkhcn) | DNKH | Import doanh nghiệp khoa học công nghệ |
| 11 | [FN_Import_DoiTuongThamGiaKHCN](#xi-fn_import_doituongthamgiakhcn) | CBTG | Import danh sách đối tượng tham gia |

---

## I. [FN_Import_NhiemVuKHCN](../functions/import/FN_Import_NhiemVuKHCN.sql)

### Mô tả
Import nhiệm vụ khoa học công nghệ. Hàm thực hiện UPSERT - cập nhật nếu đã tồn tại, thêm mới nếu chưa.

### Tham số
| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| `p_MaNhiemVu` | VARCHAR(36) | Có | | Mã nhiệm vụ |
| `p_TenNhiemVu` | VARCHAR(255) | Có | | Tên nhiệm vụ |
| `p_MaCapQuanLy` | VARCHAR(50) | Có | [`DM_PhanCapNhiemVuKHCN(Ma)`](../../danh_muc/tables/DM_PhanCapNhiemVuKHCN.sql) | Cấp quản lý nhiệm vụ |
| `p_MaCoQuanChuQuan` | VARCHAR(50) | Không | [`DM_CoQuanChuQuan(Ma)`](../../danh_muc/tables/DM_CoQuanChuQuan.sql) | Cơ quan chủ quản |
| `p_CoQuanChuTri` | VARCHAR(255) | Không | | Cơ quan chủ trì |
| `p_NguoiChuTri` | VARCHAR(255) | Không | | Người chủ trì |
| `p_MaPhanLoaiNhiemVu` | VARCHAR(50) | Có | [`DM_PhanLoaiNhiemVuKHCN(Ma)`](../../danh_muc/tables/DM_PhanLoaiNhiemVuKHCN.sql) | Phân loại nhiệm vụ |
| `p_ThuocNhiemVu` | VARCHAR(255) | Không | | Thuộc nhiệm vụ |
| `p_MaLinhVucNghienCuu` | INT | Không | [`DM_LinhVucNghienCuu(Ma)`](../../danh_muc/tables/DM_LinhVucNghienCuu.sql) | Lĩnh vực nghiên cứu khoa học |
| `p_TongKinhPhi` | NUMERIC | Không | | Tổng kinh phí của nhiệm vụ |
| `p_MaNguonKinhPhi` | VARCHAR(50) | Không | [`DM_NguonKinhPhiKHCN(Ma)`](../../danh_muc/tables/DM_NguonKinhPhiKHCN.sql) | Nguồn kinh phí |
| `p_ThoiGianBatDau` | VARCHAR(10) | Có | | Thời gian bắt đầu (DD/MM/YYYY) |
| `p_ThoiGianKetThuc` | VARCHAR(10) | Không | | Thời gian kết thúc (DD/MM/YYYY) |
| `p_DanhGiaKetQua` | VARCHAR(500) | Không | | Đánh giá kết quả nhiệm vụ |
| `p_SanPhamChinh` | VARCHAR(500) | Không | | Sản phẩm chính của nhiệm vụ |
| `p_MaTinhTrangNhiemVu` | VARCHAR(50) | Không | [`DM_TinhTrangNhiemVuKHCN(Ma)`](../../danh_muc/tables/DM_TinhTrangNhiemVuKHCN.sql) | Tình trạng của nhiệm vụ |

### Kết quả trả về
| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi |

---

## II. [FN_Import_TaiSanTriTue](../functions/import/FN_Import_TaiSanTriTue.sql)

### Mô tả
Import tài sản trí tuệ.

### Tham số
| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| `p_MaNhiemVuKHCN` | VARCHAR(36) | Không | [`NhiemVuKHCN(MaNhiemVu)`](../tables/NhiemVuKHCN.sql) | Mã nhiệm vụ KHCN |
| `p_MaGiaiPhapSangChe` | VARCHAR(36) | Có | | Mã giải pháp sáng chế |
| `p_TenTaiSanTriTue` | VARCHAR(255) | Có | | Tên tài sản trí tuệ |
| `p_ToChucCapBangGiayChungNhan` | VARCHAR(255) | Không | | Tổ chức cấp bằng, giấy chứng nhận |
| `p_MaLoaiTaiSanTriTue` | VARCHAR(50) | Không | [`DM_LoaiTaiSanTriTue(Ma)`](../../danh_muc/tables/DM_LoaiTaiSanTriTue.sql) | Loại tài sản trí tuệ |
| `p_NamDuocCapBang` | INT | Không | | Năm được cấp bằng |
| `p_ToChucCapBang` | VARCHAR(255) | Không | | Tổ chức cấp bằng |
| `p_SoBang` | VARCHAR(50) | Không | | Số bằng |
| `p_NgayCap` | VARCHAR(10) | Không | | Ngày cấp (DD/MM/YYYY) |
| `p_SoDon` | VARCHAR(50) | Không | | Số đơn |
| `p_NgayNopDon` | VARCHAR(10) | Không | | Ngày nộp đơn (DD/MM/YYYY) |
| `p_QuyetDinhCapBang` | VARCHAR(255) | Không | | Quyết định cấp bằng |
| `p_CongBoBang` | VARCHAR(255) | Không | | Công bố bằng |
| `p_IPC` | VARCHAR(50) | Không | | IPC |
| `p_ChuSoHuu` | VARCHAR(255) | Không | | Chủ sở hữu |
| `p_TacGiaSangChe` | VARCHAR(255) | Không | | Tác giả sáng chế |
| `p_TomTatNoiDung` | TEXT | Không | | Tóm tắt nội dung |
| `p_NguoiChuTri` | VARCHAR(255) | Không | | Người chủ trì |
| `p_NamDuocChapNhanDonHopLe` | INT | Không | | Năm được chấp nhận đơn hợp lệ |

### Kết quả trả về
| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi |

---

## III. [FN_Import_ChuyenGiaoCongNgheVaDaoTao](../functions/import/FN_Import_ChuyenGiaoCongNgheVaDaoTao.sql)

### Mô tả
Import chuyển giao công nghệ và đào tạo.

### Tham số
| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| `p_MaNhiemVuKHCN` | VARCHAR(36) | Không | [`NhiemVuKHCN(MaNhiemVu)`](../tables/NhiemVuKHCN.sql) | Mã nhiệm vụ KHCN |
| `p_MaSoHopDong` | VARCHAR(36) | Có | | Mã số hợp đồng |
| `p_Ten` | VARCHAR(255) | Có | | Tên |
| `p_TenDuAn` | VARCHAR(255) | Có | | Tên dự án |
| `p_TongChiPhiThucHien` | NUMERIC | Không | | Tổng chi phí thực hiện |
| `p_TongThoiGianThucHien` | INT | Không | | Tổng thời gian thực hiện |
| `p_GiaTriHopDong` | NUMERIC | Không | | Giá trị hợp đồng |
| `p_MaHinhThucChuyenGiao` | VARCHAR(50) | Không | [`DM_HinhThucChuyenGiaoCongNghe(Ma)`](../../danh_muc/tables/DM_HinhThucChuyenGiaoCongNghe.sql) | Hình thức chuyển giao công nghệ |
| `p_PhuongThucChuyenGiao` | VARCHAR(255) | Không | | Phương thức chuyển giao |
| `p_ChuSoHuu` | VARCHAR(255) | Không | | Chủ sở hữu |
| `p_DonViChuTri` | VARCHAR(255) | Không | | Đơn vị chủ trì |
| `p_DonViPhoiHop` | VARCHAR(255) | Không | | Đơn vị phối hợp |
| `p_DonViNhanChuyenGiao` | VARCHAR(255) | Không | | Đơn vị nhận chuyển giao |
| `p_TomTat` | TEXT | Không | | Tóm tắt |
| `p_MaNganhKinhTe` | VARCHAR(50) | Không | [`DM_NganhKinhTe(Ma)`](../../danh_muc/tables/DM_NganhKinhTe.sql) | Ngành kinh tế |
| `p_MaTrangThaiHopDong` | VARCHAR(50) | Không | [`DM_TrangThaiHopDong(Ma)`](../../danh_muc/tables/DM_TrangThaiHopDong.sql) | Tình trạng hợp đồng |
| `p_MaLinhVucNghienCuu` | INT | Không | [`DM_LinhVucNghienCuu(Ma)`](../../danh_muc/tables/DM_LinhVucNghienCuu.sql) | Lĩnh vực nghiên cứu |
| `p_SoNguoiDuocDaoTao` | INT | Không | | Số người được đào tạo |

### Kết quả trả về
| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi |

---

## IV. [FN_Import_BaiBaoKhoaHoc](../functions/import/FN_Import_BaiBaoKhoaHoc.sql)

### Mô tả
Import bài báo khoa học đã công bố.

### Tham số
| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| `p_MaNhiemVuKHCN` | VARCHAR(36) | Không | [`NhiemVuKHCN(MaNhiemVu)`](../tables/NhiemVuKHCN.sql) | Mã nhiệm vụ KHCN |
| `p_MaBaiBao` | VARCHAR(36) | Có | | Mã bài báo khoa học |
| `p_TenBaiBao` | VARCHAR(500) | Có | | Tên bài báo khoa học |
| `p_TenTapChi` | VARCHAR(500) | Không | | Tên tạp chí |
| `p_MaTapChiTrongNuoc` | VARCHAR(50) | Không | [`DM_TapChiTrongNuoc(Ma)`](../../danh_muc/tables/DM_TapChiTrongNuoc.sql) | Tạp chí trong nước |
| `p_MaTapChiQuocTe` | VARCHAR(50) | Không | [`DM_TapChiKhoaHocQuocTe(Ma)`](../../danh_muc/tables/DM_TapChiKhoaHocQuocTe.sql) | Tạp chí quốc tế |
| `p_MaXepHangQ` | VARCHAR(50) | Không | [`DM_XepHangQ(Ma)`](../../danh_muc/tables/DM_XepHangQ.sql) | Xếp hạng Q |
| `p_MaPhanLoaiBaiBao` | VARCHAR(50) | Có | [`DM_PhanLoaiBaiBaoKhoaHoc(Ma)`](../../danh_muc/tables/DM_PhanLoaiBaiBaoKhoaHoc.sql) | Phân loại bài báo |
| `p_GhiChuDuongDan` | VARCHAR(500) | Không | | Ghi chú đường dẫn |
| `p_TapSo` | INT | Không | | Tập số |
| `p_Trang` | INT | Không | | Trang |
| `p_NamCongBo` | INT | Có | | Năm công bố |

### Kết quả trả về
| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi |

---

## V. [FN_Import_SachDaXuatBan](../functions/import/FN_Import_SachDaXuatBan.sql)

### Mô tả
Import sách đã xuất bản.

### Tham số
| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| `p_MaNhiemVuKHCN` | VARCHAR(36) | Không | [`NhiemVuKHCN(MaNhiemVu)`](../tables/NhiemVuKHCN.sql) | Mã nhiệm vụ KHCN |
| `p_MaSach` | VARCHAR(36) | Có | | Mã sách |
| `p_TenSach` | VARCHAR(255) | Có | | Tên sách |
| `p_MaLoaiSach` | VARCHAR(50) | Có | [`DM_LoaiSachTapChi(Ma)`](../../danh_muc/tables/DM_LoaiSachTapChi.sql) | Loại sách |
| `p_MaChuanISBN` | VARCHAR(50) | Không | | Mã chuẩn ISBN |
| `p_SoTrang` | INT | Không | | Số trang |
| `p_NhaXuatBan` | VARCHAR(255) | Không | | Nhà xuất bản |
| `p_NamXuatBan` | INT | Không | | Năm xuất bản |
| `p_NamViet` | INT | Không | | Năm viết |
| `p_MaDangTaiLieu` | VARCHAR(50) | Không | [`DM_TaiLieu(Ma)`](../../danh_muc/tables/DM_TaiLieu.sql) | Dạng tài liệu |

### Kết quả trả về
| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi |

---

## VI. [FN_Import_HoatDongBaoVeMoiTruong](../functions/import/FN_Import_HoatDongBaoVeMoiTruong.sql)

### Mô tả
Import hoạt động bảo vệ môi trường.

### Tham số
| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| `p_MaNhiemVuBVMT` | VARCHAR(36) | Có | | Mã nhiệm vụ BVMT |

| `p_TenNhiemVuBVMT` | VARCHAR(255) | Có | | Tên nhiệm vụ BVMT |
| `p_MaCapQuanLy` | VARCHAR(50) | Không | [`DM_PhanCapNhiemVuKHCN(Ma)`](../../danh_muc/tables/DM_PhanCapNhiemVuKHCN.sql) | Cấp quản lý nhiệm vụ |
| `p_MaCoQuanChuQuan` | VARCHAR(50) | Không | [`DM_CoQuanChuQuan(Ma)`](../../danh_muc/tables/DM_CoQuanChuQuan.sql) | Cơ quan chủ quản |
| `p_CoQuanChuTri` | VARCHAR(255) | Không | | Cơ quan chủ trì |
| `p_MaLoaiNhiemVu` | VARCHAR(50) | Không | [`DM_LoaiNhiemVuBaoVeMoiTruong(Ma)`](../../danh_muc/tables/DM_LoaiNhiemVuBaoVeMoiTruong.sql) | Loại nhiệm vụ |
| `p_TongKinhPhi` | NUMERIC | Không | | Tổng kinh phí của nhiệm vụ |
| `p_MaNguonKinhPhi` | VARCHAR(50) | Không | [`DM_NguonKinhPhiKHCN(Ma)`](../../danh_muc/tables/DM_NguonKinhPhiKHCN.sql) | Nguồn kinh phí |
| `p_ThoiGianBatDau` | VARCHAR(10) | Không | | Thời gian bắt đầu (DD/MM/YYYY) |
| `p_ThoiGianKetThuc` | VARCHAR(10) | Không | | Thời gian kết thúc (DD/MM/YYYY) |
| `p_DanhGiaKetQua` | VARCHAR(50) | Không | | Đánh giá kết quả nhiệm vụ |
| `p_SanPhamChinh` | VARCHAR(500) | Không | | Sản phẩm chính của nhiệm vụ |
| `p_DonViLuuTru` | VARCHAR(255) | Không | | Đơn vị thực hiện lưu trữ |
| `p_MaTinhTrangNhiemVu` | VARCHAR(50) | Không | [`DM_TinhTrangNhiemVuKHCN(Ma)`](../../danh_muc/tables/DM_TinhTrangNhiemVuKHCN.sql) | Tình trạng của nhiệm vụ |

### Kết quả trả về
| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi |

---

## VII. [FN_Import_GiaiThuongKHCN](../functions/import/FN_Import_GiaiThuongKHCN.sql)

### Mô tả
Import giải thưởng khoa học công nghệ.

### Tham số
| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| `p_MaGiaiThuong` | VARCHAR(36) | Có | | Mã giải thưởng |
| `p_MaLoaiGiaiThuong` | VARCHAR(50) | Không | [`DM_LoaiGiaiThuongKHCN(Ma)`](../../danh_muc/tables/DM_LoaiGiaiThuongKHCN.sql) | Loại giải thưởng |
| `p_CoQuanToChuc` | VARCHAR(255) | Không | | Cơ quan tổ chức Giải thưởng |
| `p_TenDeTaiCongTrinh` | VARCHAR(255) | Không | | Tên đề tài, công trình được trao giải |
| `p_TenDonViDuocTraoGiai` | VARCHAR(255) | Không | | Tên đơn vị được trao giải |
| `p_MaMucGiaiThuong` | VARCHAR(50) | Không | [`DM_MucGiaiThuongKHCN(Ma)`](../../danh_muc/tables/DM_MucGiaiThuongKHCN.sql) | Mức giải thưởng |
| `p_QuyetDinhCapBangKhen` | VARCHAR(255) | Không | | Quyết định cấp bằng khen |
| `p_CoQuanBanHanhQuyetDinh` | VARCHAR(255) | Không | | Cơ quan ban hành quyết định |

### Kết quả trả về
| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi |

---

## VIII. [FN_Import_TapChiKhoaHoc](../functions/import/FN_Import_TapChiKhoaHoc.sql)

### Mô tả
Import tạp chí khoa học.

### Tham số
| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| `p_MaTapChi` | VARCHAR(36) | Có | | Mã tạp chí |
| `p_TenTapChiTiengViet` | VARCHAR(255) | Có | | Tên tạp chí Tiếng Việt |
| `p_TenTapChiTiengAnh` | VARCHAR(255) | Không | | Tên tạp chí Tiếng Anh |
| `p_MaChuanISSN` | VARCHAR(50) | Không | | Mã chuẩn ISSN/ e-ISSN |
| `p_MaLinhVucXuatBan` | INT | Không | [`DM_LinhVucNghienCuu(Ma)`](../../danh_muc/tables/DM_LinhVucNghienCuu.sql) | Lĩnh vực xuất bản |
| `p_MaXepLoaiTapChi` | VARCHAR(50) | Không | [`DM_TapChiTrongNuoc(Ma)`](../../danh_muc/tables/DM_TapChiTrongNuoc.sql) | Xếp loại Tạp chí |
| `p_SoBaiBaoNam` | INT | Không | | Số bài báo/năm |
| `p_NamPhatHanh` | INT | Không | | Năm phát hành |

### Kết quả trả về
| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi |

---

## IX. [FN_Import_NhomNghienCuuManh](../functions/import/FN_Import_NhomNghienCuuManh.sql)

### Mô tả
Import nhóm nghiên cứu mạnh.

### Tham số
| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| `p_MaNhomNghienCuuManh` | VARCHAR(36) | Có | | Mã nhóm nghiên cứu mạnh |
| `p_TenNhomNghienCuuManh` | VARCHAR(255) | Có | | Tên nhóm nghiên cứu mạnh |
| `p_SoQuyetDinhThanhLap` | VARCHAR(50) | Không | | Số quyết định thành lập |
| `p_ToChucBanHanh` | VARCHAR(255) | Không | | Tổ chức ban hành quyết định |
| `p_NgayThangNamQuyetDinh` | VARCHAR(10) | Không | | Ngày tháng năm quyết định (DD/MM/YYYY) |
| `p_CacNhiemVuKHCN` | VARCHAR(500) | Không | | Các nhiệm vụ KHCN |
| `p_TomTatKetQua` | VARCHAR(500) | Không | | Tóm tắt kết quả đạt được |

### Kết quả trả về
| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi |

---

## X. [FN_Import_DoanhNghiepKHCN](../functions/import/FN_Import_DoanhNghiepKHCN.sql)

### Mô tả
Import doanh nghiệp khoa học công nghệ.

### Tham số
| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| `p_MaDoanhNghiep` | VARCHAR(36) | Có | | Mã doanh nghiệp |
| `p_TenDoanhNghiep` | VARCHAR(255) | Có | | Tên doanh nghiệp |
| `p_MaHinhThuc` | VARCHAR(50) | Không | [`DM_HinhThucDoanhNghiepKHCN(Ma)`](../../danh_muc/tables/DM_HinhThucDoanhNghiepKHCN.sql) | Hình thức |
| `p_DiaDiemThanhLap` | VARCHAR(255) | Không | | Địa điểm thành lập |
| `p_QuyMoDauTu` | NUMERIC | Không | | Quy mô đầu tư |
| `p_KinhPhiGopVonTuTSTT` | NUMERIC | Không | | Kinh phí góp vốn từ tài sản trí tuệ |
| `p_TyLeGopVonCuaCSGDDH` | NUMERIC | Không | | Tỷ lệ góp vốn của cơ sở giáo dục đại học (%) |

### Kết quả trả về
| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi |

---

## XI. [FN_Import_DoiTuongThamGiaKHCN](../functions/import/FN_Import_DoiTuongThamGiaKHCN.sql)

### Mô tả
Import danh sách đối tượng tham gia.

### Tham số
| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| `p_MaLoaiThamGia` | VARCHAR(50) | Có | [`DM_LoaiThamGiaKHCN(Ma)`](../../danh_muc/tables/DM_LoaiThamGiaKHCN.sql) | Loại tham gia |
| `p_MaLoaiThamGiaChiTiet` | VARCHAR(50) | Có | | Mã loại tham gia |
| `p_MaDoiTuongThamGia` | VARCHAR(50) | Có | | Mã đối tượng tham gia |
| `p_MaVaiTro` | VARCHAR(50) | Có | [`DM_VaiTroThamGia(Ma)`](../../danh_muc/tables/DM_VaiTroThamGia.sql) | Vai trò |
| `p_MaPhanLoai` | VARCHAR(50) | Có | [`DM_PhanLoaiDoiTuongKHCN(Ma)`](../../danh_muc/tables/DM_PhanLoaiDoiTuongKHCN.sql) | Phân loại |

### Kết quả trả về
| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi |
