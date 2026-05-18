# Functions Import PostgreSQL - Module Người học

Tài liệu chi tiết về các hàm Import dữ liệu cho module Người học.

## Tổng quan

| # | Function | Sheet | Mô tả |
|---|----------|-------|-------|
| 1 | [FN_Import_ThongTinChung](#i-fn_import_thongtinchung) | TT | Thông tin chung học viên |
| 2 | [FN_Import_HocTapSinhVien](#ii-fn_import_hoctapsinhvien) | HT_SV | Thông tin học tập sinh viên (Đại học) |
| 3 | [FN_Import_HocTapHocVien](#iii-fn_import_hoctaphocvien) | HT_HV | Thông tin học tập học viên (Cao học) |
| 4 | [FN_Import_HocTapNghienCuuSinh](#iv-fn_import_hoctapnghiencuusinh) | HT_NCS | Thông tin học tập nghiên cứu sinh (Tiến sĩ) |
| 5 | [FN_Import_GiaoDucTheChat](#v-fn_import_giaoducthechat) | GDTC | Thông tin người học giáo dục thể chất |
| 6 | [FN_Import_ViPham](#vi-fn_import_vipham) | VP | Thông tin học vi phạm |
| 7 | [FN_Import_HocBong](#vii-fn_import_hocbong) | HP | Thông tin học bổng |
| 8 | [FN_Import_ViecLamSauTotNghiep](#viii-fn_import_vieclamsautotnghiep) | VL | Thông tin việc làm sau tốt nghiệp |
| 9 | [FN_Import_KhenThuong](#ix-fn_import_khenthuong) | KT | Danh hiệu thi đua, giải thưởng, khen thưởng người học |
| 10 | [FN_Import_KyLuat](#x-fn_import_kyluat) | KL | Kỷ luật người học |
| 11 | [FN_Import_VayTinDung](#xi-fn_import_vaytindung) | VTD | Người học vay tín dụng |

---

## I. [FN_Import_ThongTinChung](../functions/import/FN_Import_ThongTinChung.sql)

### Mô tả
Import thông tin chung học viên. Hàm thực hiện kiểm tra trùng lặp theo số CCCD/Hộ chiếu. Nếu đã tồn tại sẽ cập nhật (Update), nếu chưa sẽ thêm mới (Insert). Đồng thời validate các mã danh mục (Giới tính, Quốc tịch, Dân tộc...).

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HoVaTen` | VARCHAR(200) | Có | | Họ và tên |
| 2 | `p_NgaySinh` | VARCHAR(10) | Có | | Ngày tháng năm sinh |
| 3 | `p_MaGioiTinh` | VARCHAR(2) | Có | [`DM_GioiTinh(Ma)`](../../danh_muc/tables/DM_GioiTinh.sql) | Mã giới tính |
| 4 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/Hộ chiếu |
| 5 | `p_MaQuocTich` | VARCHAR(10) | Có | [`DM_QuocTich(Ma)`](../../danh_muc/tables/DM_QuocTich.sql) | Mã quốc tịch |
| 6 | `p_MaDanToc` | INT | Có | [`DM_DanToc(Ma)`](../../danh_muc/tables/DM_DanToc.sql) | Mã dân tộc |
| 7 | `p_Email` | VARCHAR(100) | Không | | Email |
| 8 | `p_DienThoai` | VARCHAR(20) | Không | | Số điện thoại |
| 9 | `p_SoSoBaoHiem` | VARCHAR(50) | Không | | Số sổ bảo hiểm |
| 10 | `p_MaTonGiao` | VARCHAR(2) | Không | [`DM_TonGiao(Ma)`](../../danh_muc/tables/DM_TonGiao.sql) | Mã tôn giáo |
| 11 | `p_MaLoaiKhuyetTat` | VARCHAR(2) | Không | [`DM_LoaiKhuyetTat(Ma)`](../../danh_muc/tables/DM_LoaiKhuyetTat.sql) | Mã loại khuyết tật |
| 12 | `p_MaTinhThuongTru` | INT | Không | [`DM_TinhThanhPho(ID)`](../../danh_muc/tables/DM_TinhThanhPho.sql) | Mã Tỉnh/thành phố thường trú |
| 13 | `p_MaXaPhuongThuongTru` | INT | Không | [`DM_XaPhuong(ID)`](../../danh_muc/tables/DM_XaPhuong.sql) | Mã Xã/Phường thường trú |
| 14 | `p_NoiSinh` | VARCHAR(500) | Không | | Nơi sinh |
| 15 | `p_QueQuan` | VARCHAR(500) | Không | | Quê quán |
| 16 | `p_NgayVaoDoan` | VARCHAR(10) | Không | | Ngày vào đoàn |
| 17 | `p_NgayVaoDang` | VARCHAR(10) | Không | | Ngày vào đảng |
| 18 | `p_NgayVaoDangChinhThuc` | VARCHAR(10) | Không | | Ngày vào đảng chính thức |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | Trạng thái: `INSERTED`, `UPDATED` hoặc lôi bắt đầu bằng `ERROR|...` |
| 2 | `ID` | INT | ID của bản ghi trong bảng `NguoiHoc` (nếu thành công) |

---

## II. [FN_Import_HocTapSinhVien](../functions/import/FN_Import_HocTapSinhVien.sql)

### Mô tả
Import thông tin học tập sinh viên (Đại học). Yêu cầu người học phải tồn tại trong hệ thống (kiểm tra qua CCCD).

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HoTen` | VARCHAR(200) | Có | | Họ và tên |
| 2 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/Hộ chiếu |
| 3 | `p_MaDoiTuongDauVao` | INT | Có | [`DM_DoiTuongDauVao(Ma)`](../../danh_muc/tables/DM_DoiTuongDauVao.sql) | Mã đối tượng đầu vào |
| 4 | `p_MaSinhVienNam` | VARCHAR(2) | Có | [`DM_SinhVienNam(Ma)`](../../danh_muc/tables/DM_SinhVienNam.sql) | Sinh viên năm |
| 5 | `p_MaCTDT` | VARCHAR(50) | Có | [`ChuongTrinhDaoTao(MaChuongTrinhDaoTao)`](../../chuong_trinh_dao_tao/tables/ChuongTrinhDaoTao.sql) | Mã chương trình đào tạo |
| 6 | `p_MaLoaiHinhDaoTao` | INT | Có | [`DM_LoaiHinhDaoTao(Ma)`](../../danh_muc/tables/DM_LoaiHinhDaoTao.sql) | Mã loại hình đào tạo |
| 7 | `p_DaoTaoTuNam` | INT | Có | | Đào tạo từ năm |
| 8 | `p_DaoTaoDenNam` | INT | Có | | Đào tạo đến năm |
| 9 | `p_NgayNhapHoc` | VARCHAR(10) | Có | | Ngày nhập học |
| 10 | `p_MaTrangThaiHoc` | VARCHAR(2) | Có | [`DM_TrangThaiHoc(Ma)`](../../danh_muc/tables/DM_TrangThaiHoc.sql) | Mã trạng thái học |
| 11 | `p_SoQDTrungTuyen` | VARCHAR(100) | Không | | Số quyết định trúng tuyển |
| 12 | `p_NgayKyQDTrungTuyen` | VARCHAR(10) | Không | | Ngày ký quyết định trúng tuyển |
| 13 | `p_KetQuaTuyenSinh` | VARCHAR(500) | Không | | Kết quả tuyển sinh |
| 14 | `p_Khoa` | VARCHAR(200) | Không | | Khoa |
| 15 | `p_LopSinhHoat` | VARCHAR(100) | Không | | Lớp sinh hoạt/Lớp niên chế |
| 16 | `p_BangTNLienThong` | INT | Không | [`DM_LuaChon(Ma)`](../../danh_muc/tables/DM_LuaChon.sql) | Bằng tốt nghiệp liên thông |
| 17 | `p_ONoiTru` | INT | Không | [`DM_LuaChon(Ma)`](../../danh_muc/tables/DM_LuaChon.sql) | Đang ở nội trú |
| 18 | `p_NgayChuyenTrangThai` | VARCHAR(10) | Không | | Ngày chuyển trạng thái |
| 19 | `p_SoQDThoiHocBaoLuu` | VARCHAR(100) | Không | | Số quyết định(Thôi học/Buộc thôi học/Bảo lưu...) |
| 20 | `p_ThoiGianTotNghiep` | VARCHAR(10) | Không | | Thời gian tốt nghiệp |
| 21 | `p_MaLoaiTotNghiep` | VARCHAR(2) | Không | [`DM_LoaiTotNghiep(Ma)`](../../danh_muc/tables/DM_LoaiTotNghiep.sql) | Mã loại tốt nghiệp |
| 22 | `p_SoQDTotNghiep` | VARCHAR(100) | Không | | Số quyết định tốt nghiệp |
| 23 | `p_NgayQDCongNhanTN` | VARCHAR(10) | Không | | Ngày QĐ công nhận tốt nghiệp |
| 24 | `p_MaSinhVien` | VARCHAR(50) | Không | | Mã sinh viên |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `HocTapSinhVien` |

---

## III. [FN_Import_HocTapHocVien](../functions/import/FN_Import_HocTapHocVien.sql)

### Mô tả
Import thông tin học tập học viên (Cao học).

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HoTen` | VARCHAR(200) | Có | | Họ và tên |
| 2 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/Hộ chiếu |
| 3 | `p_MaDoiTuongDauVao` | INT | Có | [`DM_DoiTuongDauVao(Ma)`](../../danh_muc/tables/DM_DoiTuongDauVao.sql) | Mã đối tượng đầu vào |
| 4 | `p_MaSinhVienNam` | VARCHAR(2) | Có | [`DM_SinhVienNam(Ma)`](../../danh_muc/tables/DM_SinhVienNam.sql) | Sinh viên năm |
| 5 | `p_MaCTDT` | VARCHAR(50) | Có | [`ChuongTrinhDaoTao(MaChuongTrinhDaoTao)`](../../chuong_trinh_dao_tao/tables/ChuongTrinhDaoTao.sql) | Mã chương trình đào tạo |
| 6 | `p_MaLoaiHinhDaoTao` | INT | Có | [`DM_LoaiHinhDaoTao(Ma)`](../../danh_muc/tables/DM_LoaiHinhDaoTao.sql) | Mã loại hình đào tạo |
| 7 | `p_DaoTaoTuNam` | INT | Có | | Đào tạo từ năm |
| 8 | `p_DaoTaoDenNam` | INT | Có | | Đào tạo đến năm |
| 9 | `p_NgayNhapHoc` | VARCHAR(10) | Có | | Ngày nhập học |
| 10 | `p_MaTrangThaiHoc` | VARCHAR(2) | Có | [`DM_TrangThaiHoc(Ma)`](../../danh_muc/tables/DM_TrangThaiHoc.sql) | Mã trạng thái học |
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
| 26 | `p_MaHocVien` | VARCHAR(50) | Không | | Mã học viên |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `HocTapHocVien` |

---

## IV. [FN_Import_HocTapNghienCuuSinh](../functions/import/FN_Import_HocTapNghienCuuSinh.sql)

### Mô tả
Import thông tin học tập nghiên cứu sinh (Tiến sĩ).

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HoTen` | VARCHAR(200) | Có | | Họ và tên |
| 2 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/Hộ chiếu |
| 3 | `p_MaDoiTuongDauVao` | INT | Có | [`DM_DoiTuongDauVao(Ma)`](../../danh_muc/tables/DM_DoiTuongDauVao.sql) | Mã đối tượng đầu vào |
| 4 | `p_MaSinhVienNam` | VARCHAR(2) | Có | [`DM_SinhVienNam(Ma)`](../../danh_muc/tables/DM_SinhVienNam.sql) | Sinh viên năm |
| 5 | `p_MaCTDT` | VARCHAR(50) | Có | [`ChuongTrinhDaoTao(MaChuongTrinhDaoTao)`](../../chuong_trinh_dao_tao/tables/ChuongTrinhDaoTao.sql) | Mã chương trình đào tạo |
| 6 | `p_MaLoaiHinhDaoTao` | INT | Có | [`DM_LoaiHinhDaoTao(Ma)`](../../danh_muc/tables/DM_LoaiHinhDaoTao.sql) | Mã loại hình đào tạo |
| 7 | `p_DaoTaoTuNam` | INT | Có | | Đào tạo từ năm |
| 8 | `p_DaoTaoDenNam` | INT | Có | | Đào tạo đến năm |
| 9 | `p_NgayNhapHoc` | VARCHAR(10) | Có | | Ngày nhập học |
| 10 | `p_MaTrangThaiHoc` | VARCHAR(2) | Có | [`DM_TrangThaiHoc(Ma)`](../../danh_muc/tables/DM_TrangThaiHoc.sql) | Mã trạng thái học |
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
| 26 | `p_MaHocVienNCS` | VARCHAR(50) | Không | | Mã NCS |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `HocTapNghienCuuSinh` |

---

## V. [FN_Import_GiaoDucTheChat](../functions/import/FN_Import_GiaoDucTheChat.sql)

### Mô tả
Import thông tin người học giáo dục thể chất.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HoTen` | VARCHAR(200) | Có | | Họ và tên |
| 2 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/Hộ chiếu |
| 3 | `p_KetQuaHocTap` | VARCHAR(500) | Không | | Kết quả học tập |
| 4 | `p_TieuChuanDanhGiaXepLoai` | VARCHAR(500) | Không | | Tiêu chuẩn đánh giá, xếp loại thể lực học sinh, sinh viên |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `GiaoDucTheChat` |

---

## VI. [FN_Import_ViPham](../functions/import/FN_Import_ViPham.sql)

### Mô tả
Import thông tin học vi phạm.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/Hộ chiếu |
| 2 | `p_ThoiGianViPham` | VARCHAR(10) | Có | | Thời gian vi phạm |
| 3 | `p_MaLoaiViPham` | VARCHAR(2) | Có | [`DM_LoaiViPham(Ma)`](../../danh_muc/tables/DM_LoaiViPham.sql) | Mã loại vi phạm |
| 4 | `p_NoiDungViPham` | VARCHAR(1000) | Không | | Nội dung vi phạm |
| 5 | `p_HinhThucXuLy` | VARCHAR(500) | Không | | Hình thức xử lý |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `ViPham` |

---

## VII. [FN_Import_HocBong](../functions/import/FN_Import_HocBong.sql)

### Mô tả
Import thông tin học bổng.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/Hộ chiếu |
| 2 | `p_TenHocBong` | VARCHAR(500) | Không | | Tên học bổng |
| 3 | `p_DonViTaiTro` | VARCHAR(500) | Không | | Đơn vị tài trợ |
| 4 | `p_ThoiGianTraoTang` | VARCHAR(10) | Không | | Thời gian trao tặng học bổng |
| 5 | `p_MaLoaiHocBong` | INT | Không | [`DM_LoaiHocBong(Ma)`](../../danh_muc/tables/DM_LoaiHocBong.sql) | Mã loại học bổng |
| 6 | `p_GiaTriHocBong` | DECIMAL | Không | | Giá trị học bổng |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `HocBong` |

---

## VIII. [FN_Import_ViecLamSauTotNghiep](../functions/import/FN_Import_ViecLamSauTotNghiep.sql)

### Mô tả
Import thông tin việc làm sau tốt nghiệp.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/Hộ chiếu |
| 2 | `p_ThoiGianTuyenDung` | VARCHAR(10) | Có | | Thời gian tuyển dụng |
| 3 | `p_MaViTriViecLam` | INT | Có | [`DM_ViTriViecLam(Ma)`](../../danh_muc/tables/DM_ViTriViecLam.sql) | Mã vị trí việc làm |
| 4 | `p_TenDonViCapBang` | VARCHAR(500) | Không | | Tên đơn vị cấp bằng |
| 5 | `p_DonViTuyenDung` | VARCHAR(500) | Không | | Đơn vị tuyển dụng |
| 6 | `p_MaHinhThucTuyenDung` | INT | Không | [`DM_HinhThucTuyenDung(Ma)`](../../danh_muc/tables/DM_HinhThucTuyenDung.sql) | Mã hình thức tuyển dụng |
| 7 | `p_MucLuongKhoiDiem` | DECIMAL | Không | | Mức lương khởi điểm |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `ViecLamSauTotNghiep` |

---

## IX. [FN_Import_KhenThuong](../functions/import/FN_Import_KhenThuong.sql)

### Mô tả
Import danh hiệu thi đua, giải thưởng, khen thưởng người học.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/Hộ chiếu |
| 2 | `p_MaLoaiThiDuaGiaiThuong` | INT | Có | [`DM_LoaiThiDuaGiaiThuong(Ma)`](../../danh_muc/tables/DM_LoaiThiDuaGiaiThuong.sql) | Mã loại danh hiệu thi đua, giải thưởng, khen thưởng |
| 3 | `p_MaThiDuaGiaiThuong` | INT | Có | [`DM_ThiDuaGiaiThuongKhenThuong(ID)`](../../danh_muc/tables/DM_ThiDuaGiaiThuongKhenThuong.sql) | Mã danh hiệu thi đua, giải thưởng, khen thưởng |
| 4 | `p_NamKhenThuong` | INT | Có | | Năm khen thưởng |
| 5 | `p_SoQDKhenThuong` | VARCHAR(100) | Không | | Số quyết định khen thưởng |
| 6 | `p_MaPhuongThucKhenThuong` | INT | Không | [`DM_PhuongThucKhenThuong(Ma)`](../../danh_muc/tables/DM_PhuongThucKhenThuong.sql) | Mã phương thức khen thưởng |
| 7 | `p_MaCapKhenThuong` | INT | Không | [`DM_CapKhenThuong(Ma)`](../../danh_muc/tables/DM_CapKhenThuong.sql) | Mã cấp khen thưởng |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `KhenThuong` |

---

## X. [FN_Import_KyLuat](../functions/import/FN_Import_KyLuat.sql)

### Mô tả
Import kỷ luật người học.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/Hộ chiếu |
| 2 | `p_MaLoaiKyLuat` | INT | Có | [`DM_LoaiKyLuat(Ma)`](../../danh_muc/tables/DM_LoaiKyLuat.sql) | Mã loại kỷ luật |
| 3 | `p_LyDo` | VARCHAR(1000) | Không | | Lý do |
| 4 | `p_MaCapQuyetDinh` | INT | Không | [`DM_CapKhenThuong(Ma)`](../../danh_muc/tables/DM_CapKhenThuong.sql) | Mã cấp quyết định |
| 5 | `p_SoQuyetDinh` | VARCHAR(100) | Không | | Số quyết định |
| 6 | `p_NgayQuyetDinh` | VARCHAR(10) | Không | | Ngày tháng năm quyết định |
| 7 | `p_NamBiKyLuat` | INT | Không | | Năm bị kỷ luật |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `KyLuat` |

---

## XI. [FN_Import_VayTinDung](../functions/import/FN_Import_VayTinDung.sql)

### Mô tả
Import người học vay tín dụng.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/Hộ chiếu |
| 2 | `p_SoTienDuocVay` | DECIMAL | Có | | Số tiền được vay |
| 3 | `p_NgayVay` | VARCHAR(10) | Có | | Ngày vay |
| 4 | `p_ThoiHanVay` | INT | Có | | Thời hạn vay (Tháng) |
| 5 | `p_TenToChucTinDung` | VARCHAR(500) | Không | | Tên tổ chức tín dụng |
| 6 | `p_DiaChi` | VARCHAR(500) | Không | | Địa chỉ |
| 7 | `p_MaTinhTrangVay` | INT | Không | [`DM_LuaChon(Ma)`](../../danh_muc/tables/DM_LuaChon.sql) | Tình trạng vay |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `VayTinDung` |

---
*Cập nhật lần cuối: 17/01/2026*
