# Functions Import PostgreSQL - Module Chương trình đào tạo

Tài liệu chi tiết về các hàm Import dữ liệu cho module Chương trình đào tạo.

## Tổng quan

| # | Function | Sheet | Mô tả |
|---|----------|-------|-------|
| 1 | [FN_Import_ChuongTrinhDaoTao](#i-fn_import_chuongtrinhdaotao) | CTDT | Chương trình đào tạo |
| 2 | [FN_Import_NamApDung](#ii-fn_import_namapdung) | NAD | Danh sách đào tạo năm áp dụng |
| 3 | [FN_Import_QuyetDinhCapPhep](#iii-fn_import_quyetdinhcapphep) | CPCT | Quyết định cấp phép chương trình chỉ dùng cho chương trình nước ngoài |
| 4 | [FN_Import_ThongTinKiemDinh](#iv-fn_import_thongtinkiemdinh) | TTKD | Thông tin kiểm định của chương trình |
| 5 | [FN_Import_GiaHan](#v-fn_import_giahan) | GH | Danh sách gia hạn chương trình đào tạo |
| 6 | [FN_Import_NgonNguGiangDay](#vi-fn_import_ngonngugiangday) | NN | Danh sách ngôn ngữ giảng dạy |

---

## I. [FN_Import_ChuongTrinhDaoTao](../functions/import/FN_Import_ChuongTrinhDaoTao.sql)

### Mô tả
Import chương trình đào tạo. Hàm thực hiện kiểm tra trùng lặp theo mã chương trình đào tạo. Nếu đã tồn tại sẽ cập nhật (Update), nếu chưa sẽ thêm mới (Insert). Đồng thời validate các mã danh mục.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_MaNganhDaoTao` | VARCHAR(20) | Có | [`DM_NganhDaoTao(Ma)`](../../danh_muc/tables/DM_NganhDaoTao.sql) | Mã ngành đào tạo |
| 2 | `p_MaChuongTrinhDaoTao` | VARCHAR(50) | Có | | Mã chương trình đào tạo |
| 3 | `p_TenChuongTrinh` | VARCHAR(500) | Có | | Tên chương trình |
| 4 | `p_NamBatDauTuyenSinh` | INT | Có | | Năm bắt đầu tuyển sinh |
| 5 | `p_MaLoaiChuongTrinhDaoTao` | INT | Có | [`DM_LoaiChuongTrinhDaoTao(Ma)`](../../danh_muc/tables/DM_LoaiChuongTrinhDaoTao.sql) | Mã loại chương trình đào tạo |
| 6 | `p_MaHinhThucDaoTao` | VARCHAR(10) | Có | [`DM_HinhThucDaoTao(Ma)`](../../danh_muc/tables/DM_HinhThucDaoTao.sql) | Mã hình thức đào tạo |
| 7 | `p_MaHocCheDaoTao` | INT | Có | [`DM_HocCheDaoTao(Ma)`](../../danh_muc/tables/DM_HocCheDaoTao.sql) | Mã học chế đào tạo |
| 8 | `p_NgayBanHanhChuanDauRa` | VARCHAR(10) | Có | | Ngày tháng năm ban hành Chuẩn đầu ra |
| 9 | `p_MaTrinhDoDaoTao` | INT | Có | [`DM_TrinhDoDaoTao(Ma)`](../../danh_muc/tables/DM_TrinhDoDaoTao.sql) | Mã trình độ đào tạo |
| 10 | `p_ThoiGianDaoTaoChuan` | INT | Có | | Thời gian đào tạo chuẩn |
| 11 | `p_TenChuongTrinhTiengAnh` | VARCHAR(500) | Không | | Tên chương trình bằng tiếng Anh |
| 12 | `p_TenCoSoDaoTaoNuocNgoai` | VARCHAR(500) | Không | | Tên cơ sở đào tạo nước ngoài |
| 13 | `p_MaLoaiChuongTrinhLienKetDaoTao` | INT | Không | [`DM_LoaiChuongTrinhLienKetDaoTao(Ma)`](../../danh_muc/tables/DM_LoaiChuongTrinhLienKetDaoTao.sql) | Mã loại chương trình liên kết đào tạo |
| 14 | `p_DiaDiemDaoTao` | VARCHAR(500) | Không | | Địa điểm đào tạo |
| 15 | `p_MaQuocGiaTruSoChinh` | VARCHAR(10) | Không | [`DM_QuocTich(Ma)`](../../danh_muc/tables/DM_QuocTich.sql) | Mã quốc gia của trường nước ngoài đặt trụ sở chính |
| 16 | `p_ChuanDauRa` | TEXT | Không | | Chuẩn đầu ra |
| 17 | `p_MaDonViCapBang` | INT | Không | [`DM_DonViCapBang(Ma)`](../../danh_muc/tables/DM_DonViCapBang.sql) | Mã đơn vị cấp bằng |
| 18 | `p_CacLoaiChungChiChapThuan` | VARCHAR(500) | Không | | Các loại chứng chỉ được chấp thuận cho chương trình |
| 19 | `p_DonViThucHienChuongTrinh` | VARCHAR(500) | Không | | Đơn vị thực hiện chương trình |
| 20 | `p_MaTrangThaiChuongTrinh` | INT | Không | [`DM_TrangThaiChuongTrinhDaoTao(Ma)`](../../danh_muc/tables/DM_TrangThaiChuongTrinhDaoTao.sql) | Mã trạng thái chương trình |
| 21 | `p_ChuanDauRaNgoaiNgu` | TEXT | Không | | Chuẩn đầu ra ngoại ngữ |
| 22 | `p_ChuanDauRaTinHoc` | TEXT | Không | | Chuẩn đầu ra tin học |
| 23 | `p_HocPhiTaiVietNam` | NUMERIC | Không | | Học phí tại Việt Nam |
| 24 | `p_HocPhiTaiNuocNgoai` | NUMERIC | Không | | Học phí tại nước ngoài |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | Trạng thái: `INSERTED`, `UPDATED` hoặc lỗi bắt đầu bằng `ERROR\|...` |
| 2 | `ID` | INT | ID của bản ghi trong bảng `ChuongTrinhDaoTao` (nếu thành công) |

---

## II. [FN_Import_NamApDung](../functions/import/FN_Import_NamApDung.sql)

### Mô tả
Import danh sách đào tạo năm áp dụng. Yêu cầu chương trình đào tạo phải tồn tại trong hệ thống (kiểm tra qua mã chương trình).

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_TenChuongTrinhDaoTao` | VARCHAR(500) | Có | | Tên chương trình đào tạo |
| 2 | `p_MaChuongTrinhDaoTao` | VARCHAR(50) | Có | [`ChuongTrinhDaoTao(MaChuongTrinhDaoTao)`](../tables/ChuongTrinhDaoTao.sql) | Mã chương trình đào tạo |
| 3 | `p_MaChuongTrinhNamApDung` | VARCHAR(50) | Có | | Mã chương trình theo năm áp dụng |
| 4 | `p_NamApDung` | INT | Có | | Năm áp dụng |
| 5 | `p_SoTinChiToiThieuTotNghiep` | INT | Không | | Số tín chỉ tối thiểu tốt nghiệp |
| 6 | `p_TongHocPhiToanKhoa` | NUMERIC | Không | | Tổng học phí toàn khóa |
| 7 | `p_ChiTieuTuyenSinhHangNam` | INT | Không | | Chỉ tiêu tuyển sinh hằng năm |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | Trạng thái: `INSERTED`, `UPDATED` hoặc lỗi bắt đầu bằng `ERROR\|...` |
| 2 | `ID` | INT | ID của bản ghi trong bảng `NamApDung` (nếu thành công) |

---

## III. [FN_Import_QuyetDinhCapPhep](../functions/import/FN_Import_QuyetDinhCapPhep.sql)

### Mô tả
Import quyết định cấp phép chương trình đào tạo chỉ dùng cho chương trình nước ngoài. Yêu cầu chương trình đào tạo phải tồn tại trong hệ thống.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_TenChuongTrinhDaoTao` | VARCHAR(500) | Có | | Tên chương trình đào tạo |
| 2 | `p_MaChuongTrinhDaoTao` | VARCHAR(50) | Có | [`ChuongTrinhDaoTao(MaChuongTrinhDaoTao)`](../tables/ChuongTrinhDaoTao.sql) | Mã chương trình đào tạo |
| 3 | `p_MaLoaiQuyetDinh` | VARCHAR(2) | Có | [`DM_LoaiQuyetDinhCTDT(Ma)`](../../danh_muc/tables/DM_LoaiQuyetDinhCTDT.sql) | Mã loại quyết định |
| 4 | `p_MaHinhThucDaoTao` | VARCHAR(10) | Có | [`DM_HinhThucDaoTao(Ma)`](../../danh_muc/tables/DM_HinhThucDaoTao.sql) | Mã hình thức đào tạo |
| 5 | `p_SoQuyetDinh` | VARCHAR(100) | Không | | Số quyết định/văn bản phê duyệt |
| 6 | `p_NgayBanHanhQuyetDinh` | VARCHAR(10) | Không | | Ngày tháng năm ban hành quyết định/văn bản phê duyệt |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | Trạng thái: `INSERTED` hoặc lỗi bắt đầu bằng `ERROR\|...` |
| 2 | `ID` | INT | ID của bản ghi trong bảng `QuyetDinhCapPhep` (nếu thành công) |

---

## IV. [FN_Import_ThongTinKiemDinh](../functions/import/FN_Import_ThongTinKiemDinh.sql)

### Mô tả
Import thông tin kiểm định của chương trình. Yêu cầu chương trình đào tạo phải tồn tại trong hệ thống.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_TenChuongTrinhDaoTao` | VARCHAR(500) | Có | | Tên chương trình đào tạo |
| 2 | `p_MaChuongTrinhDaoTao` | VARCHAR(50) | Có | [`ChuongTrinhDaoTao(MaChuongTrinhDaoTao)`](../tables/ChuongTrinhDaoTao.sql) | Mã chương trình đào tạo |
| 3 | `p_MaToChucKiemDinh` | VARCHAR(50) | Có | [`DM_ToChucKiemDinh(Ma)`](../../danh_muc/tables/DM_ToChucKiemDinh.sql) | Mã tổ chức kiểm định |
| 4 | `p_MaKetQuaKiemDinh` | VARCHAR(2) | Có | [`DM_KetQuaKiemDinh(Ma)`](../../danh_muc/tables/DM_KetQuaKiemDinh.sql) | Mã kết quả kiểm định |
| 5 | `p_SoQuyetDinh` | VARCHAR(100) | Không | | Số quyết định |
| 6 | `p_NgayCapChungNhanKiemDinh` | VARCHAR(10) | Không | | Ngày tháng năm cấp chứng nhận kiểm định |
| 7 | `p_ThoiHanKiemDinh` | VARCHAR(10) | Không | | Thời hạn kiểm định |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | Trạng thái: `INSERTED`, `UPDATED` hoặc lỗi bắt đầu bằng `ERROR\|...` |
| 2 | `ID` | INT | ID của bản ghi trong bảng `ThongTinKiemDinh_CTDT` (nếu thành công) |

---

## V. [FN_Import_GiaHan](../functions/import/FN_Import_GiaHan.sql)

### Mô tả
Import danh sách gia hạn chương trình đào tạo. Yêu cầu chương trình đào tạo phải tồn tại trong hệ thống.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_TenChuongTrinhDaoTao` | VARCHAR(500) | Có | | Tên chương trình đào tạo |
| 2 | `p_MaChuongTrinhDaoTao` | VARCHAR(50) | Có | [`ChuongTrinhDaoTao(MaChuongTrinhDaoTao)`](../tables/ChuongTrinhDaoTao.sql) | Mã chương trình đào tạo |
| 3 | `p_SoQuyetDinhGiaHan` | VARCHAR(100) | Có | | Số quyết định gia hạn |
| 4 | `p_NgayBanHanhVanBanGiaHan` | VARCHAR(10) | Có | | Ngày ban hành văn bản gia hạn |
| 5 | `p_GiaHanLanThu` | INT | Không | | Gia hạn lần thứ |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | Trạng thái: `INSERTED` hoặc lỗi bắt đầu bằng `ERROR\|...` |
| 2 | `ID` | INT | ID của bản ghi trong bảng `GiaHan` (nếu thành công) |

---

## VI. [FN_Import_NgonNguGiangDay](../functions/import/FN_Import_NgonNguGiangDay.sql)

### Mô tả
Import danh sách ngôn ngữ giảng dạy. Yêu cầu chương trình đào tạo phải tồn tại trong hệ thống.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_TenChuongTrinhDaoTao` | VARCHAR(500) | Có | | Tên chương trình đào tạo |
| 2 | `p_MaChuongTrinhDaoTao` | VARCHAR(50) | Có | [`ChuongTrinhDaoTao(MaChuongTrinhDaoTao)`](../tables/ChuongTrinhDaoTao.sql) | Mã chương trình đào tạo |
| 3 | `p_MaNgonNguGiangDay` | VARCHAR(10) | Có | [`DM_NgoaiNgu(Ma)`](../../danh_muc/tables/DM_NgoaiNgu.sql) | Mã ngôn ngữ giảng dạy |
| 4 | `p_MaTrinhDoNgonNguDauVao` | INT | Không | [`DM_KhungNangLucNgoaiNgu(Ma)`](../../danh_muc/tables/DM_KhungNangLucNgoaiNgu.sql) | Mã trình độ ngôn ngữ đầu vào |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | Trạng thái: `INSERTED`, `UPDATED` hoặc lỗi bắt đầu bằng `ERROR\|...` |
| 2 | `ID` | INT | ID của bản ghi trong bảng `NgonNguGiangDay` (nếu thành công) |

---
*Cập nhật lần cuối: 23/01/2026*
