# Functions Update PostgreSQL - Module Khoa học công nghệ

Tài liệu chi tiết về các hàm Update dữ liệu cho module Khoa học công nghệ.
Các hàm Update thường yêu cầu mã định danh của bản ghi cần cập nhật và các tham số tùy chọn tương ứng với các trường dữ liệu. Nếu tham số được truyền vào là `NULL` (hoặc rỗng đối với chuỗi), giá trị cũ trong cơ sở dữ liệu sẽ được giữ nguyên (không thay đổi).

## Tổng quan

| # | Function | Sheet | Mô tả |
|---|----------|-------|-------|
| 1 | [FN_Update_NhiemVuKHCN](#i-fn_update_nhiemvukhcn) | TT | Cập nhật nhiệm vụ khoa học công nghệ |
| 2 | [FN_Update_TaiSanTriTue](#ii-fn_update_taisantritue) | TSTT | Cập nhật tài sản trí tuệ |
| 3 | [FN_Update_ChuyenGiaoCongNgheVaDaoTao](#iii-fn_update_chuyengiaocongnghevadaotao) | CGDT | Cập nhật chuyển giao công nghệ và đào tạo |
| 4 | [FN_Update_BaiBaoKhoaHoc](#iv-fn_update_baibaokhoahoc) | BBKH | Cập nhật bài báo khoa học đã công bố |
| 5 | [FN_Update_SachDaXuatBan](#v-fn_update_sachdaxuatban) | SXB | Cập nhật sách đã xuất bản |
| 6 | [FN_Update_HoatDongBaoVeMoiTruong](#vi-fn_update_hoatdongbaovemoitruong) | HDBVMT | Cập nhật hoạt động bảo vệ môi trường |
| 7 | [FN_Update_GiaiThuongKHCN](#vii-fn_update_giaithuongkhcn) | GTKH | Cập nhật giải thưởng khoa học công nghệ |
| 8 | [FN_Update_TapChiKhoaHoc](#viii-fn_update_tapchikhoahoc) | TCKH | Cập nhật tạp chí khoa học |
| 9 | [FN_Update_NhomNghienCuuManh](#ix-fn_update_nhomnghiencuumanh) | NNCM | Cập nhật nhóm nghiên cứu mạnh |
| 10 | [FN_Update_DoanhNghiepKHCN](#x-fn_update_doanhnghiepkhcn) | DNKH | Cập nhật doanh nghiệp khoa học công nghệ |
| 11 | [FN_Update_DoiTuongThamGiaKHCN](#xi-fn_update_doituongthamgiakhcn) | CBTG | Cập nhật danh sách đối tượng tham gia |

---

## I. [FN_Update_NhiemVuKHCN](../functions/update/FN_Update_NhiemVuKHCN.sql)

### Mô tả
Cập nhật nhiệm vụ khoa học công nghệ.

### Tham số
| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| `p_MaNhiemVu` | VARCHAR(36) | Có | | Mã nhiệm vụ cần cập nhật |
| `p_TenNhiemVu` | VARCHAR(255) | Không | | Tên nhiệm vụ |
| `p_MaCapQuanLy` | VARCHAR(50) | Không | [`DM_PhanCapNhiemVuKHCN(Ma)`](../../danh_muc/tables/DM_PhanCapNhiemVuKHCN.sql) | Cấp quản lý nhiệm vụ |
| `p_MaCoQuanChuQuan` | VARCHAR(50) | Không | [`DM_CoQuanChuQuan(Ma)`](../../danh_muc/tables/DM_CoQuanChuQuan.sql) | Cơ quan chủ quản |
| `p_CoQuanChuTri` | VARCHAR(255) | Không | | Cơ quan chủ trì |
| `p_NguoiChuTri` | VARCHAR(255) | Không | | Người chủ trì |
| `p_MaPhanLoaiNhiemVu` | VARCHAR(50) | Không | [`DM_PhanLoaiNhiemVuKHCN(Ma)`](../../danh_muc/tables/DM_PhanLoaiNhiemVuKHCN.sql) | Phân loại nhiệm vụ |
| `p_ThuocNhiemVu` | VARCHAR(255) | Không | | Thuộc nhiệm vụ |
| `p_MaLinhVucNghienCuu` | INT | Không | [`DM_LinhVucNghienCuu(Ma)`](../../danh_muc/tables/DM_LinhVucNghienCuu.sql) | Lĩnh vực nghiên cứu khoa học |
| `p_TongKinhPhi` | NUMERIC | Không | | Tổng kinh phí của nhiệm vụ |
| `p_MaNguonKinhPhi` | VARCHAR(50) | Không | [`DM_NguonKinhPhiKHCN(Ma)`](../../danh_muc/tables/DM_NguonKinhPhiKHCN.sql) | Nguồn kinh phí |
| `p_ThoiGianBatDau` | VARCHAR(10) | Không | | Thời gian bắt đầu (DD/MM/YYYY) |
| `p_ThoiGianKetThuc` | VARCHAR(10) | Không | | Thời gian kết thúc (DD/MM/YYYY) |
| `p_DanhGiaKetQua` | VARCHAR(500) | Không | | Đánh giá kết quả nhiệm vụ |
| `p_SanPhamChinh` | VARCHAR(500) | Không | | Sản phẩm chính của nhiệm vụ |
| `p_MaTinhTrangNhiemVu` | VARCHAR(50) | Không | [`DM_TinhTrangNhiemVuKHCN(Ma)`](../../danh_muc/tables/DM_TinhTrangNhiemVuKHCN.sql) | Tình trạng của nhiệm vụ |

### Kết quả trả về
| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi đã cập nhật |

---

## II. [FN_Update_TaiSanTriTue](../functions/update/FN_Update_TaiSanTriTue.sql)

### Mô tả
Cập nhật tài sản trí tuệ.

### Tham số
| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| `p_MaGiaiPhapSangChe` | VARCHAR(36) | Có | | Mã giải pháp sáng chế cần cập nhật |
| `p_MaNhiemVuKHCN` | VARCHAR(36) | Không | [`NhiemVuKHCN(MaNhiemVu)`](../tables/NhiemVuKHCN.sql) | Mã nhiệm vụ KHCN |
| `p_TenTaiSanTriTue` | VARCHAR(255) | Không | | Tên tài sản trí tuệ |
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
| `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi đã cập nhật |

---

## III. [FN_Update_ChuyenGiaoCongNgheVaDaoTao](../functions/update/FN_Update_ChuyenGiaoCongNgheVaDaoTao.sql)

### Mô tả
Cập nhật chuyển giao công nghệ và đào tạo.

### Tham số
| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| `p_MaSoHopDong` | VARCHAR(36) | Có | | Mã số hợp đồng cần cập nhật |
| `p_MaNhiemVuKHCN` | VARCHAR(36) | Không | [`NhiemVuKHCN(MaNhiemVu)`](../tables/NhiemVuKHCN.sql) | Mã nhiệm vụ KHCN |
| `p_Ten` | VARCHAR(255) | Không | | Tên |
| `p_TenDuAn` | VARCHAR(255) | Không | | Tên dự án |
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
| `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi đã cập nhật |

---

## IV. [FN_Update_BaiBaoKhoaHoc](../functions/update/FN_Update_BaiBaoKhoaHoc.sql)

### Mô tả
Cập nhật bài báo khoa học đã công bố.

### Tham số
| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| `p_MaBaiBao` | VARCHAR(36) | Có | | Mã bài báo khoa học cần cập nhật |
| `p_MaNhiemVuKHCN` | VARCHAR(36) | Không | [`NhiemVuKHCN(MaNhiemVu)`](../tables/NhiemVuKHCN.sql) | Mã nhiệm vụ KHCN |
| `p_TenBaiBao` | VARCHAR(500) | Không | | Tên bài báo khoa học |
| `p_TenTapChi` | VARCHAR(500) | Không | | Tên tạp chí |
| `p_MaTapChiTrongNuoc` | VARCHAR(50) | Không | [`DM_TapChiTrongNuoc(Ma)`](../../danh_muc/tables/DM_TapChiTrongNuoc.sql) | Tạp chí trong nước |
| `p_MaTapChiQuocTe` | VARCHAR(50) | Không | [`DM_TapChiKhoaHocQuocTe(Ma)`](../../danh_muc/tables/DM_TapChiKhoaHocQuocTe.sql) | Tạp chí quốc tế |
| `p_MaXepHangQ` | VARCHAR(50) | Không | [`DM_XepHangQ(Ma)`](../../danh_muc/tables/DM_XepHangQ.sql) | Xếp hạng Q |
| `p_MaPhanLoaiBaiBao` | VARCHAR(50) | Không | [`DM_PhanLoaiBaiBaoKhoaHoc(Ma)`](../../danh_muc/tables/DM_PhanLoaiBaiBaoKhoaHoc.sql) | Phân loại bài báo |
| `p_GhiChuDuongDan` | VARCHAR(500) | Không | | Ghi chú đường dẫn |
| `p_TapSo` | INT | Không | | Tập số |
| `p_Trang` | INT | Không | | Trang |
| `p_NamCongBo` | INT | Không | | Năm công bố |

### Kết quả trả về
| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi đã cập nhật |

---

## V. [FN_Update_SachDaXuatBan](../functions/update/FN_Update_SachDaXuatBan.sql)

### Mô tả
Cập nhật sách đã xuất bản.

### Tham số
| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| `p_MaSach` | VARCHAR(36) | Có | | Mã sách cần cập nhật |
| `p_MaNhiemVuKHCN` | VARCHAR(36) | Không | [`NhiemVuKHCN(MaNhiemVu)`](../tables/NhiemVuKHCN.sql) | Mã nhiệm vụ KHCN |
| `p_TenSach` | VARCHAR(255) | Không | | Tên sách |
| `p_MaLoaiSach` | VARCHAR(50) | Không | [`DM_LoaiSachTapChi(Ma)`](../../danh_muc/tables/DM_LoaiSachTapChi.sql) | Loại sách |
| `p_MaChuanISBN` | VARCHAR(50) | Không | | Mã chuẩn ISBN |
| `p_SoTrang` | INT | Không | | Số trang |
| `p_NhaXuatBan` | VARCHAR(255) | Không | | Nhà xuất bản |
| `p_NamXuatBan` | INT | Không | | Năm xuất bản |
| `p_NamViet` | INT | Không | | Năm viết |
| `p_MaDangTaiLieu` | VARCHAR(50) | Không | [`DM_TaiLieu(Ma)`](../../danh_muc/tables/DM_TaiLieu.sql) | Dạng tài liệu |

### Kết quả trả về
| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi đã cập nhật |

---

## VI. [FN_Update_HoatDongBaoVeMoiTruong](../functions/update/FN_Update_HoatDongBaoVeMoiTruong.sql)

### Mô tả
Cập nhật hoạt động bảo vệ môi trường.

### Tham số
| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| `p_MaNhiemVuBVMT` | VARCHAR(36) | Có | | Mã nhiệm vụ BVMT cần cập nhật |
| `p_TenNhiemVuBVMT` | VARCHAR(255) | Không | | Tên nhiệm vụ BVMT |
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
| `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi đã cập nhật |

---

## VII. [FN_Update_GiaiThuongKHCN](../functions/update/FN_Update_GiaiThuongKHCN.sql)

### Mô tả
Cập nhật giải thưởng khoa học công nghệ.

### Tham số
| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| `p_MaGiaiThuong` | VARCHAR(36) | Có | | Mã giải thưởng cần cập nhật |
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
| `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi đã cập nhật |

---

## VIII. [FN_Update_TapChiKhoaHoc](../functions/update/FN_Update_TapChiKhoaHoc.sql)

### Mô tả
Cập nhật tạp chí khoa học.

### Tham số
| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| `p_MaTapChi` | VARCHAR(36) | Có | | Mã tạp chí cần cập nhật |
| `p_TenTapChiTiengViet` | VARCHAR(255) | Không | | Tên tạp chí Tiếng Việt |
| `p_TenTapChiTiengAnh` | VARCHAR(255) | Không | | Tên tạp chí Tiếng Anh |
| `p_MaChuanISSN` | VARCHAR(50) | Không | | Mã chuẩn ISSN/ e-ISSN |
| `p_MaLinhVucXuatBan` | INT | Không | [`DM_LinhVucNghienCuu(Ma)`](../../danh_muc/tables/DM_LinhVucNghienCuu.sql) | Lĩnh vực xuất bản |
| `p_MaXepLoaiTapChi` | VARCHAR(50) | Không | [`DM_TapChiTrongNuoc(Ma)`](../../danh_muc/tables/DM_TapChiTrongNuoc.sql) | Xếp loại Tạp chí |
| `p_SoBaiBaoNam` | INT | Không | | Số bài báo/năm |
| `p_NamPhatHanh` | INT | Không | | Năm phát hành |

### Kết quả trả về
| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi đã cập nhật |

---

## IX. [FN_Update_NhomNghienCuuManh](../functions/update/FN_Update_NhomNghienCuuManh.sql)

### Mô tả
Cập nhật nhóm nghiên cứu mạnh.

### Tham số
| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| `p_MaNhomNghienCuuManh` | VARCHAR(36) | Có | | Mã nhóm nghiên cứu mạnh cần cập nhật |
| `p_TenNhomNghienCuuManh` | VARCHAR(255) | Không | | Tên nhóm nghiên cứu mạnh |
| `p_SoQuyetDinhThanhLap` | VARCHAR(50) | Không | | Số quyết định thành lập |
| `p_ToChucBanHanh` | VARCHAR(255) | Không | | Tổ chức ban hành quyết định |
| `p_NgayThangNamQuyetDinh` | VARCHAR(10) | Không | | Ngày tháng năm quyết định (DD/MM/YYYY) |
| `p_CacNhiemVuKHCN` | VARCHAR(500) | Không | | Các nhiệm vụ KHCN |
| `p_TomTatKetQua` | VARCHAR(500) | Không | | Tóm tắt kết quả đạt được |

### Kết quả trả về
| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi đã cập nhật |

---

## X. [FN_Update_DoanhNghiepKHCN](../functions/update/FN_Update_DoanhNghiepKHCN.sql)

### Mô tả
Cập nhật doanh nghiệp khoa học công nghệ.

### Tham số
| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| `p_MaDoanhNghiep` | VARCHAR(36) | Có | | Mã doanh nghiệp cần cập nhật |
| `p_TenDoanhNghiep` | VARCHAR(255) | Không | | Tên doanh nghiệp |
| `p_MaHinhThuc` | VARCHAR(50) | Không | [`DM_HinhThucDoanhNghiepKHCN(Ma)`](../../danh_muc/tables/DM_HinhThucDoanhNghiepKHCN.sql) | Hình thức |
| `p_DiaDiemThanhLap` | VARCHAR(255) | Không | | Địa điểm thành lập |
| `p_QuyMoDauTu` | NUMERIC | Không | | Quy mô đầu tư |
| `p_KinhPhiGopVonTuTSTT` | NUMERIC | Không | | Kinh phí góp vốn từ tài sản trí tuệ |
| `p_TyLeGopVonCuaCSGDDH` | NUMERIC | Không | | Tỷ lệ góp vốn của cơ sở giáo dục đại học (%) |

### Kết quả trả về
| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi đã cập nhật |

---

## XI. [FN_Update_DoiTuongThamGiaKHCN](../functions/update/FN_Update_DoiTuongThamGiaKHCN.sql)

### Mô tả
Cập nhật danh sách đối tượng tham gia.

### Tham số
| Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---------|------|----------|------------|-------|
| `p_ID` | INT | Có | | ID bản ghi cần cập nhật |
| `p_MaLoaiThamGia` | VARCHAR(50) | Không | [`DM_LoaiThamGiaKHCN(Ma)`](../../danh_muc/tables/DM_LoaiThamGiaKHCN.sql) | Loại tham gia |
| `p_MaLoaiThamGiaChiTiet` | VARCHAR(50) | Không | | Mã loại tham gia |
| `p_MaDoiTuongThamGia` | VARCHAR(50) | Không | | Mã đối tượng tham gia |
| `p_MaVaiTro` | VARCHAR(50) | Không | [`DM_VaiTroThamGia(Ma)`](../../danh_muc/tables/DM_VaiTroThamGia.sql) | Vai trò |
| `p_MaPhanLoai` | VARCHAR(50) | Không | [`DM_PhanLoaiDoiTuongKHCN(Ma)`](../../danh_muc/tables/DM_PhanLoaiDoiTuongKHCN.sql) | Phân loại |

### Kết quả trả về
| Cột | Kiểu | Mô tả |
|-----|------|-------|
| `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| `ID` | INT | ID bản ghi đã cập nhật |
