# Functions Update PostgreSQL - Module Người học

Tài liệu chi tiết về các hàm Update dữ liệu cho module Người học.
Các hàm Update thường yêu cầu ID của bản ghi cần cập nhật và các tham số tùy chọn tương ứng với các trường dữ liệu. Nếu tham số được truyền vào là `NULL` (hoặc rỗng đối với chuỗi), giá trị cũ trong cơ sở dữ liệu sẽ được giữ nguyên (không thay đổi).

## Tổng quan

| # | Function | Sheet | Mô tả |
|---|----------|-------|-------|
| 1 | [FN_Update_ThongTinChung](#i-fn_update_thongtinchung) | TT | Thông tin chung học viên |
| 2 | [FN_Update_HocTapSinhVien](#ii-fn_update_hoctapsinhvien) | HT_SV | Thông tin học tập sinh viên (Đại học) |
| 3 | [FN_Update_HocTapHocVien](#iii-fn_update_hoctaphocvien) | HT_HV | Thông tin học tập học viên (Cao học) |
| 4 | [FN_Update_HocTapNghienCuuSinh](#iv-fn_update_hoctapnghiencuusinh) | HT_NCS | Thông tin học tập nghiên cứu sinh (Tiến sĩ) |
| 5 | [FN_Update_GiaoDucTheChat](#v-fn_update_giaoducthechat) | GDTC | Thông tin người học giáo dục thể chất |
| 6 | [FN_Update_ViPham](#vi-fn_update_vipham) | VP | Thông tin học vi phạm |
| 7 | [FN_Update_HocBong](#vii-fn_update_hocbong) | HP | Thông tin học bổng |
| 8 | [FN_Update_ViecLamSauTotNghiep](#viii-fn_update_vieclamsautotnghiep) | VL | Thông tin việc làm sau tốt nghiệp |
| 9 | [FN_Update_KhenThuong](#ix-fn_update_khenthuong) | KT | Danh hiệu thi đua, giải thưởng, khen thưởng người học |
| 10 | [FN_Update_KyLuat](#x-fn_update_kyluat) | KL | Kỷ luật người học |
| 11 | [FN_Update_VayTinDung](#xi-fn_update_vaytindung) | VTD | Người học vay tín dụng |

---

## I. [FN_Update_ThongTinChung](../functions/update/FN_Update_ThongTinChung.sql)

### Mô tả
Cập nhật thông tin chung học viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_NguoiHocID` | INT | Có | | ID bản ghi Người học |
| 2 | `p_HoVaTen` | VARCHAR(200) | Không | | Họ và tên |
| 3 | `p_NgaySinh` | VARCHAR(10) | Không | | Ngày tháng năm sinh |
| 4 | `p_MaGioiTinh` | VARCHAR(2) | Không | [`DM_GioiTinh(Ma)`](../../danh_muc/tables/DM_GioiTinh.sql) | Mã giới tính |
| 5 | `p_SoCCCD` | VARCHAR(20) | Không | | Số CCCD/Hộ chiếu |
| 6 | `p_MaQuocTich` | VARCHAR(10) | Không | [`DM_QuocTich(Ma)`](../../danh_muc/tables/DM_QuocTich.sql) | Mã quốc tịch |
| 7 | `p_MaDanToc` | INT | Không | [`DM_DanToc(Ma)`](../../danh_muc/tables/DM_DanToc.sql) | Mã dân tộc |
| 8 | `p_Email` | VARCHAR(100) | Không | | Email |
| 9 | `p_DienThoai` | VARCHAR(20) | Không | | Số điện thoại |
| 10 | `p_SoSoBaoHiem` | VARCHAR(50) | Không | | Số sổ bảo hiểm |
| 11 | `p_MaTonGiao` | VARCHAR(2) | Không | [`DM_TonGiao(Ma)`](../../danh_muc/tables/DM_TonGiao.sql) | Mã tôn giáo |
| 12 | `p_MaLoaiKhuyetTat` | VARCHAR(2) | Không | [`DM_LoaiKhuyetTat(Ma)`](../../danh_muc/tables/DM_LoaiKhuyetTat.sql) | Mã loại khuyết tật |
| 13 | `p_MaTinhThuongTru` | INT | Không | [`DM_TinhThanhPho(ID)`](../../danh_muc/tables/DM_TinhThanhPho.sql) | Mã Tỉnh/thành phố thường trú |
| 14 | `p_MaXaPhuongThuongTru` | INT | Không | [`DM_XaPhuong(ID)`](../../danh_muc/tables/DM_XaPhuong.sql) | Mã Xã/Phường thường trú |
| 15 | `p_NoiSinh` | VARCHAR(500) | Không | | Nơi sinh |
| 16 | `p_QueQuan` | VARCHAR(500) | Không | | Quê quán |
| 17 | `p_NgayVaoDoan` | VARCHAR(10) | Không | | Ngày vào đoàn |
| 18 | `p_NgayVaoDang` | VARCHAR(10) | Không | | Ngày vào đảng |
| 19 | `p_NgayVaoDangChinhThuc` | VARCHAR(10) | Không | | Ngày vào đảng chính thức |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi đã cập nhật |

---

## II. [FN_Update_HocTapSinhVien](../functions/update/FN_Update_HocTapSinhVien.sql)

### Mô tả
Cập nhật thông tin học tập sinh viên (Đại học).

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HocTapSinhVienID` | INT | Có | | ID bản ghi Học tập sinh viên |
| 2 | `p_MaSinhVien` | VARCHAR(50) | Không | | Mã sinh viên |
| 3 | `p_MaDoiTuongDauVao` | INT | Không | [`DM_DoiTuongDauVao(Ma)`](../../danh_muc/tables/DM_DoiTuongDauVao.sql) | Mã đối tượng đầu vào |
| 4 | `p_SoQDTrungTuyen` | VARCHAR(100) | Không | | Số quyết định trúng tuyển |
| 5 | `p_NgayKyQDTrungTuyen` | VARCHAR(10) | Không | | Ngày ký quyết định trúng tuyển |
| 6 | `p_MaSinhVienNam` | VARCHAR(2) | Không | [`DM_SinhVienNam(Ma)`](../../danh_muc/tables/DM_SinhVienNam.sql) | Sinh viên năm |
| 7 | `p_KetQuaTuyenSinh` | VARCHAR(500) | Không | | Kết quả tuyển sinh |
| 8 | `p_MaCTDT` | VARCHAR(50) | Không | [`ChuongTrinhDaoTao(MaChuongTrinhDaoTao)`](../../chuong_trinh_dao_tao/tables/ChuongTrinhDaoTao.sql) | Mã chương trình đào tạo |
| 9 | `p_MaLoaiHinhDaoTao` | INT | Không | [`DM_LoaiHinhDaoTao(Ma)`](../../danh_muc/tables/DM_LoaiHinhDaoTao.sql) | Mã loại hình đào tạo |
| 10 | `p_DaoTaoTuNam` | INT | Không | | Đào tạo từ năm |
| 11 | `p_DaoTaoDenNam` | INT | Không | | Đào tạo đến năm |
| 12 | `p_Khoa` | VARCHAR(200) | Không | | Khoa |
| 13 | `p_LopSinhHoat` | VARCHAR(100) | Không | | Lớp sinh hoạt/Lớp niên chế |
| 14 | `p_BangTNLienThong` | INT | Không | [`DM_LuaChon(Ma)`](../../danh_muc/tables/DM_LuaChon.sql) | Bằng tốt nghiệp liên thông |
| 15 | `p_ONoiTru` | INT | Không | [`DM_LuaChon(Ma)`](../../danh_muc/tables/DM_LuaChon.sql) | Đang ở nội trú |
| 16 | `p_NgayNhapHoc` | VARCHAR(10) | Không | | Ngày nhập học |
| 17 | `p_MaTrangThaiHoc` | VARCHAR(2) | Không | [`DM_TrangThaiHoc(Ma)`](../../danh_muc/tables/DM_TrangThaiHoc.sql) | Mã trạng thái học |
| 18 | `p_NgayChuyenTrangThai` | VARCHAR(10) | Không | | Ngày chuyển trạng thái |
| 19 | `p_SoQDThoiHocBaoLuu` | VARCHAR(100) | Không | | Số quyết định(Thôi học/Buộc thôi học/Bảo lưu...) |
| 20 | `p_ThoiGianTotNghiep` | VARCHAR(10) | Không | | Thời gian tốt nghiệp |
| 21 | `p_MaLoaiTotNghiep` | VARCHAR(2) | Không | [`DM_LoaiTotNghiep(Ma)`](../../danh_muc/tables/DM_LoaiTotNghiep.sql) | Mã loại tốt nghiệp |
| 22 | `p_SoQDTotNghiep` | VARCHAR(100) | Không | | Số quyết định tốt nghiệp |
| 23 | `p_NgayQDCongNhanTN` | VARCHAR(10) | Không | | Ngày QĐ công nhận tốt nghiệp |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi đã cập nhật |

---

## III. [FN_Update_HocTapHocVien](../functions/update/FN_Update_HocTapHocVien.sql)

### Mô tả
Cập nhật thông tin học tập học viên (Cao học).

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HocTapHVID` | INT | Có | | ID bản ghi Học tập học viên |
| 2 | `p_MaHocVien` | VARCHAR(50) | Không | | Mã học viên |
| 3 | `p_MaCTDT` | VARCHAR(50) | Không | [`ChuongTrinhDaoTao(MaChuongTrinhDaoTao)`](../../chuong_trinh_dao_tao/tables/ChuongTrinhDaoTao.sql) | Mã chương trình đào tạo |
| 4 | `p_MaDoiTuongDauVao` | INT | Không | [`DM_DoiTuongDauVao(Ma)`](../../danh_muc/tables/DM_DoiTuongDauVao.sql) | Mã đối tượng đầu vào |
| 5 | `p_MaSinhVienNam` | VARCHAR(2) | Không | [`DM_SinhVienNam(Ma)`](../../danh_muc/tables/DM_SinhVienNam.sql) |  Sinh viên năm |
| 6 | `p_MaLoaiHinhDaoTao` | INT | Không | [`DM_LoaiHinhDaoTao(Ma)`](../../danh_muc/tables/DM_LoaiHinhDaoTao.sql) | Mã loại hình đào tạo |
| 7 | `p_DaoTaoTuNam` | INT | Không | | Đào tạo từ năm |
| 8 | `p_DaoTaoDenNam` | INT | Không | | Đào tạo đến năm |
| 9 | `p_NgayNhapHoc` | VARCHAR(10) | Không | | Ngày nhập học |
| 10 | `p_MaTrangThaiHoc` | VARCHAR(2) | Không | [`DM_TrangThaiHoc(Ma)`](../../danh_muc/tables/DM_TrangThaiHoc.sql) | Mã trạng thái học |
| 11 | `p_NgayChuyenTrangThai` | VARCHAR(10) | Không | | Ngày chuyển trạng thái |
| 12 | `p_SoQDThoiHocBaoLuu` | VARCHAR(100) | Không | | Số quyết định(Thôi học/Buộc thôi học/Bảo lưu...) |
| 13 | `p_TenLuanVan` | VARCHAR(1000) | Không | | Tên luận văn/luận án |
| 14 | `p_NgayBaoVeCapTruong` | VARCHAR(10) | Không | | Ngày bảo vệ cấp trường |
| 15 | `p_NgayBaoVeCapCoSo` | VARCHAR(10) | Không | | Ngày bảo vệ cấp cơ sở |
| 16 | `p_QuyChuanNHD` | VARCHAR(200) | Không | | Quy chuẩn người hướng dẫn |
| 17 | `p_CCCDNHDChinh` | VARCHAR(20) | Không | [`CanBo(SoCCCD)`](../../can_bo/tables/CanBo.sql) | CCCD người hướng dẫn chính |
| 18 | `p_CCCDNHDPhu` | VARCHAR(20) | Không | [`CanBo(SoCCCD)`](../../can_bo/tables/CanBo.sql) | CCCD người hướng dẫn phụ |
| 19 | `p_SoQDCongNhan` | VARCHAR(100) | Không | | Số QĐ công nhận |
| 20 | `p_NgayQDCongNhan` | VARCHAR(10) | Không | | Ngày QĐ công nhận |
| 21 | `p_MaLoaiTotNghiep` | VARCHAR(2) | Không | [`DM_LoaiTotNghiep(Ma)`](../../danh_muc/tables/DM_LoaiTotNghiep.sql) | Mã loại tốt nghiệp |
| 22 | `p_SoQDHDBVCapCS` | VARCHAR(100) | Không | | Số QĐ thành lập HĐ bảo vệ cấp cơ sở |
| 23 | `p_NgayQDHDBVCapCS` | VARCHAR(10) | Không | | Ngày QĐ thành lập HĐ bảo vệ cấp cơ sở |
| 24 | `p_SoQDHDBVCapTruong` | VARCHAR(100) | Không | | Số QĐ thành lập HĐ bảo vệ cấp trường |
| 25 | `p_NgayQDHDBVCapTruong` | VARCHAR(10) | Không | | Ngày QĐ thành lập HĐ bảo vệ cấp trường |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi đã cập nhật |

---

## IV. [FN_Update_HocTapNghienCuuSinh](../functions/update/FN_Update_HocTapNghienCuuSinh.sql)

### Mô tả
Cập nhật thông tin học tập nghiên cứu sinh (Tiến sĩ).

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HocTapNCSID` | INT | Có | | ID bản ghi Học tập nghiên cứu sinh |
| 2 | `p_MaDoiTuongDauVao` | INT | Không | [`DM_DoiTuongDauVao(Ma)`](../../danh_muc/tables/DM_DoiTuongDauVao.sql) | Mã đối tượng đầu vào |
| 3 | `p_MaSinhVienNam` | VARCHAR(2) | Không | [`DM_SinhVienNam(Ma)`](../../danh_muc/tables/DM_SinhVienNam.sql) | Sinh viên năm |
| 4 | `p_MaCTDT` | VARCHAR(50) | Không | [`ChuongTrinhDaoTao(MaChuongTrinhDaoTao)`](../../chuong_trinh_dao_tao/tables/ChuongTrinhDaoTao.sql) | Mã chương trình đào tạo |
| 5 | `p_MaLoaiHinhDaoTao` | INT | Không | [`DM_LoaiHinhDaoTao(Ma)`](../../danh_muc/tables/DM_LoaiHinhDaoTao.sql) | Mã loại hình đào tạo |
| 6 | `p_DaoTaoTuNam` | INT | Không | | Đào tạo từ năm |
| 7 | `p_DaoTaoDenNam` | INT | Không | | Đào tạo đến năm |
| 8 | `p_NgayNhapHoc` | VARCHAR(10) | Không | | Ngày nhập học |
| 9 | `p_MaTrangThaiHoc` | VARCHAR(2) | Không | [`DM_TrangThaiHoc(Ma)`](../../danh_muc/tables/DM_TrangThaiHoc.sql) | Mã trạng thái học |
| 10 | `p_NgayChuyenTrangThai` | VARCHAR(10) | Không | | Ngày chuyển trạng thái |
| 11 | `p_SoQDThoiHocBaoLuu` | VARCHAR(100) | Không | | Số quyết định(Thôi học/Buộc thôi học/Bảo lưu...) |
| 12 | `p_TenLuanVan` | VARCHAR(1000) | Không | | Tên luận văn/luận án |
| 13 | `p_NgayBaoVeCapTruong` | VARCHAR(10) | Không | | Ngày bảo vệ cấp trường |
| 14 | `p_NgayBaoVeCapCoSo` | VARCHAR(10) | Không | | Ngày bảo vệ cấp cơ sở |
| 15 | `p_QuyChuanNHD` | VARCHAR(200) | Không | | Quy chuẩn người hướng dẫn |
| 16 | `p_CCCDNHDChinh` | VARCHAR(20) | Không | [`CanBo(SoCCCD)`](../../can_bo/tables/CanBo.sql) | CCCD người hướng dẫn chính |
| 17 | `p_CCCDNHDPhu` | VARCHAR(20) | Không | [`CanBo(SoCCCD)`](../../can_bo/tables/CanBo.sql) | CCCD người hướng dẫn phụ |
| 18 | `p_SoQDCongNhan` | VARCHAR(100) | Không | | Số QĐ công nhận |
| 19 | `p_NgayQDCongNhan` | VARCHAR(10) | Không | | Ngày QĐ công nhận |
| 20 | `p_MaLoaiTotNghiep` | VARCHAR(2) | Không | [`DM_LoaiTotNghiep(Ma)`](../../danh_muc/tables/DM_LoaiTotNghiep.sql) | Mã loại tốt nghiệp |
| 21 | `p_SoQDHDBVCapCS` | VARCHAR(100) | Không | | Số QĐ thành lập HĐ bảo vệ cấp cơ sở |
| 22 | `p_NgayQDHDBVCapCS` | VARCHAR(10) | Không | | Ngày QĐ thành lập HĐ bảo vệ cấp cơ sở |
| 23 | `p_SoQDHDBVCapTruong` | VARCHAR(100) | Không | | Số QĐ thành lập HĐ bảo vệ cấp trường |
| 24 | `p_NgayQDHDBVCapTruong` | VARCHAR(10) | Không | | Ngày QĐ thành lập HĐ bảo vệ cấp trường |
| 25 | `p_MaHocVienNCS` | VARCHAR(50) | Không | | Mã NCS |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi đã cập nhật |

---

## V. [FN_Update_GiaoDucTheChat](../functions/update/FN_Update_GiaoDucTheChat.sql)

### Mô tả
Cập nhật thông tin người học giáo dục thể chất.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_GiaoDucTheChatID` | INT | Có | | ID bản ghi Giáo dục thể chất |
| 2 | `p_KetQuaHocTap` | VARCHAR(500) | Không | | Kết quả học tập |
| 3 | `p_TieuChuanDanhGiaXepLoai` | VARCHAR(500) | Không | | Tiêu chuẩn đánh giá, xếp loại thể lực học sinh, sinh viên |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi đã cập nhật |

---

## VI. [FN_Update_ViPham](../functions/update/FN_Update_ViPham.sql)

### Mô tả
Cập nhật thông tin học vi phạm.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ViPhamID` | INT | Có | | ID bản ghi Vi phạm |
| 2 | `p_ThoiGianViPham` | VARCHAR(10) | Không | | Thời gian vi phạm |
| 3 | `p_NoiDungViPham` | VARCHAR(1000) | Không | | Nội dung vi phạm |
| 4 | `p_HinhThucXuLy` | VARCHAR(500) | Không | | Hình thức xử lý |
| 5 | `p_MaLoaiViPham` | VARCHAR(2) | Không | [`DM_LoaiViPham(Ma)`](../../danh_muc/tables/DM_LoaiViPham.sql) | Mã loại vi phạm |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi đã cập nhật |

---

## VII. [FN_Update_HocBong](../functions/update/FN_Update_HocBong.sql)

### Mô tả
Cập nhật thông tin học bổng.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HocBongID` | INT | Có | | ID bản ghi Học bổng |
| 2 | `p_TenHocBong` | VARCHAR(500) | Không | | Tên học bổng |
| 3 | `p_DonViTaiTro` | VARCHAR(500) | Không | | Đơn vị tài trợ |
| 4 | `p_ThoiGianTraoTang` | VARCHAR(10) | Không | | Thời gian trao tặng học bổng |
| 5 | `p_MaLoaiHocBong` | INT | Không | [`DM_LoaiHocBong(Ma)`](../../danh_muc/tables/DM_LoaiHocBong.sql) | Mã loại học bổng |
| 6 | `p_GiaTriHocBong` | DECIMAL | Không | | Giá trị học bổng |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi đã cập nhật |

---

## VIII. [FN_Update_ViecLamSauTotNghiep](../functions/update/FN_Update_ViecLamSauTotNghiep.sql)

### Mô tả
Cập nhật thông tin việc làm sau tốt nghiệp.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ViecLamID` | INT | Có | | ID bản ghi Việc làm sau tốt nghiệp |
| 2 | `p_TenDonViCapBang` | VARCHAR(500) | Không | | Tên đơn vị cấp bằng |
| 3 | `p_DonViTuyenDung` | VARCHAR(500) | Không | | Đơn vị tuyển dụng |
| 4 | `p_MaHinhThucTuyenDung` | INT | Không | [`DM_HinhThucTuyenDung(Ma)`](../../danh_muc/tables/DM_HinhThucTuyenDung.sql) | Mã hình thức tuyển dụng |
| 5 | `p_ThoiGianTuyenDung` | VARCHAR(10) | Không | | Thời gian tuyển dụng |
| 6 | `p_MaViTriViecLam` | INT | Không | [`DM_ViTriViecLam(Ma)`](../../danh_muc/tables/DM_ViTriViecLam.sql) | Mã vị trí việc làm |
| 7 | `p_MucLuongKhoiDiem` | DECIMAL | Không | | Mức lương khởi điểm |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi đã cập nhật |

---

## IX. [FN_Update_KhenThuong](../functions/update/FN_Update_KhenThuong.sql)

### Mô tả
Cập nhật danh hiệu thi đua, giải thưởng, khen thưởng người học.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_KhenThuongID` | INT | Có | | ID bản ghi Khen thưởng |
| 2 | `p_MaLoaiThiDuaGiaiThuong` | INT | Không | [`DM_LoaiThiDuaGiaiThuong(Ma)`](../../danh_muc/tables/DM_LoaiThiDuaGiaiThuong.sql) | Mã loại danh hiệu thi đua, giải thưởng, khen thưởng |
| 3 | `p_MaThiDuaGiaiThuong` | INT | Không | [`DM_ThiDuaGiaiThuongKhenThuong(ID)`](../../danh_muc/tables/DM_ThiDuaGiaiThuongKhenThuong.sql) | Mã danh hiệu thi đua, giải thưởng, khen thưởng |
| 4 | `p_SoQDKhenThuong` | VARCHAR(100) | Không | | Số quyết định khen thưởng |
| 5 | `p_MaPhuongThucKhenThuong` | INT | Không | [`DM_PhuongThucKhenThuong(Ma)`](../../danh_muc/tables/DM_PhuongThucKhenThuong.sql) | Mã phương thức khen thưởng |
| 6 | `p_NamKhenThuong` | INT | Không | | Năm khen thưởng |
| 7 | `p_MaCapKhenThuong` | INT | Không | [`DM_CapKhenThuong(Ma)`](../../danh_muc/tables/DM_CapKhenThuong.sql) | Mã cấp khen thưởng |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi đã cập nhật |

---

## X. [FN_Update_KyLuat](../functions/update/FN_Update_KyLuat.sql)

### Mô tả
Cập nhật kỷ luật người học.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_KyLuatID` | INT | Có | | ID bản ghi Kỷ luật |
| 2 | `p_MaLoaiKyLuat` | INT | Không | [`DM_LoaiKyLuat(Ma)`](../../danh_muc/tables/DM_LoaiKyLuat.sql) | Mã loại kỷ luật |
| 3 | `p_LyDo` | VARCHAR(1000) | Không | | Lý do |
| 4 | `p_MaCapQuyetDinh` | INT | Không | [`DM_CapKhenThuong(Ma)`](../../danh_muc/tables/DM_CapKhenThuong.sql) | Mã cấp quyết định |
| 5 | `p_SoQuyetDinh` | VARCHAR(100) | Không | | Số quyết định |
| 6 | `p_NgayQuyetDinh` | VARCHAR(10) | Không | | Ngày tháng năm quyết định |
| 7 | `p_NamBiKyLuat` | INT | Không | | Năm bị kỷ luật |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi đã cập nhật |

---

## XI. [FN_Update_VayTinDung](../functions/update/FN_Update_VayTinDung.sql)

### Mô tả
Cập nhật người học vay tín dụng.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_VayTinDungID` | INT | Có | | ID bản ghi Vay tín dụng |
| 2 | `p_SoTienDuocVay` | DECIMAL | Không | | Số tiền được vay |
| 3 | `p_TenToChucTinDung` | VARCHAR(500) | Không | | Tên tổ chức tín dụng |
| 4 | `p_NgayVay` | VARCHAR(10) | Không | | Ngày vay |
| 5 | `p_DiaChi` | VARCHAR(500) | Không | | Địa chỉ |
| 6 | `p_ThoiHanVay` | INT | Không | | Thời hạn vay (tháng) |
| 7 | `p_MaTinhTrangVay` | INT | Không | [`DM_LuaChon(Ma)`](../../danh_muc/tables/DM_LuaChon.sql) | Tình trạng vay |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi đã cập nhật |

---
*Cập nhật lần cuối: 17/01/2026*
