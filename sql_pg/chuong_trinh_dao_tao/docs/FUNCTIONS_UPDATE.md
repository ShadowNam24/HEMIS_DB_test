# Functions Update PostgreSQL - Module Chương trình đào tạo

Tài liệu chi tiết về các hàm Update dữ liệu cho module Chương trình đào tạo.
Các hàm Update thường yêu cầu ID của bản ghi cần cập nhật và các tham số tùy chọn tương ứng với các trường dữ liệu. Nếu tham số được truyền vào là `NULL` (hoặc rỗng đối với chuỗi), giá trị cũ trong cơ sở dữ liệu sẽ được giữ nguyên (không thay đổi).

## Tổng quan

| # | Function | Sheet | Mô tả |
|---|----------|-------|-------|
| 1 | [FN_Update_ChuongTrinhDaoTao](#i-fn_update_chuongtrinhdaotao) | CTDT | Chương trình đào tạo |
| 2 | [FN_Update_NamApDung](#ii-fn_update_namapdung) | NAD | Danh sách đào tạo năm áp dụng |
| 3 | [FN_Update_QuyetDinhCapPhep](#iii-fn_update_quyetdinhcapphep) | CPCT | Quyết định cấp phép chương trình chỉ dùng cho chương trình nước ngoài |
| 4 | [FN_Update_ThongTinKiemDinh](#iv-fn_update_thongtinkiemdinh) | TTKD | Thông tin kiểm định của chương trình |
| 5 | [FN_Update_GiaHan](#v-fn_update_giahan) | GH | Danh sách gia hạn chương trình đào tạo |
| 6 | [FN_Update_NgonNguGiangDay](#vi-fn_update_ngonngugiangday) | NN | Danh sách ngôn ngữ giảng dạy |

---

## I. [FN_Update_ChuongTrinhDaoTao](../functions/update/FN_Update_ChuongTrinhDaoTao.sql)

### Mô tả
Cập nhật chương trình đào tạo.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi Chương trình đào tạo |
| 2 | `p_TenChuongTrinh` | VARCHAR(500) | Không | | Tên chương trình |
| 3 | `p_TenChuongTrinhTiengAnh` | VARCHAR(500) | Không | | Tên chương trình bằng tiếng Anh |
| 4 | `p_NamBatDauTuyenSinh` | INT | Không | | Năm bắt đầu tuyển sinh |
| 5 | `p_TenCoSoDaoTaoNuocNgoai` | VARCHAR(500) | Không | | Tên cơ sở đào tạo nước ngoài |
| 6 | `p_MaLoaiChuongTrinhDaoTao` | INT | Không | [`DM_LoaiChuongTrinhDaoTao(Ma)`](../../danh_muc/tables/DM_LoaiChuongTrinhDaoTao.sql) | Mã loại chương trình đào tạo |
| 7 | `p_MaHinhThucDaoTao` | VARCHAR(10) | Không | [`DM_HinhThucDaoTao(Ma)`](../../danh_muc/tables/DM_HinhThucDaoTao.sql) | Mã hình thức đào tạo |
| 8 | `p_MaLoaiChuongTrinhLienKetDaoTao` | INT | Không | [`DM_LoaiChuongTrinhLienKetDaoTao(Ma)`](../../danh_muc/tables/DM_LoaiChuongTrinhLienKetDaoTao.sql) | Mã loại chương trình liên kết đào tạo |
| 9 | `p_DiaDiemDaoTao` | VARCHAR(500) | Không | | Địa điểm đào tạo |
| 10 | `p_MaHocCheDaoTao` | INT | Không | [`DM_HocCheDaoTao(Ma)`](../../danh_muc/tables/DM_HocCheDaoTao.sql) | Mã học chế đào tạo |
| 11 | `p_MaQuocGiaTruSoChinh` | VARCHAR(10) | Không | [`DM_QuocTich(Ma)`](../../danh_muc/tables/DM_QuocTich.sql) | Mã quốc gia của trường nước ngoài đặt trụ sở chính |
| 12 | `p_NgayBanHanhChuanDauRa` | VARCHAR(10) | Không | | Ngày tháng năm ban hành Chuẩn đầu ra |
| 13 | `p_MaTrinhDoDaoTao` | INT | Không | [`DM_TrinhDoDaoTao(Ma)`](../../danh_muc/tables/DM_TrinhDoDaoTao.sql) | Mã trình độ đào tạo |
| 14 | `p_ThoiGianDaoTaoChuan` | INT | Không | | Thời gian đào tạo chuẩn |
| 15 | `p_ChuanDauRa` | TEXT | Không | | Chuẩn đầu ra |
| 16 | `p_MaDonViCapBang` | INT | Không | [`DM_DonViCapBang(Ma)`](../../danh_muc/tables/DM_DonViCapBang.sql) | Mã đơn vị cấp bằng |
| 17 | `p_CacLoaiChungChiChapThuan` | VARCHAR(500) | Không | | Các loại chứng chỉ được chấp thuận cho chương trình |
| 18 | `p_DonViThucHienChuongTrinh` | VARCHAR(500) | Không | | Đơn vị thực hiện chương trình |
| 19 | `p_MaTrangThaiChuongTrinh` | INT | Không | [`DM_TrangThaiChuongTrinhDaoTao(Ma)`](../../danh_muc/tables/DM_TrangThaiChuongTrinhDaoTao.sql) | Mã trạng thái chương trình |
| 20 | `p_ChuanDauRaNgoaiNgu` | TEXT | Không | | Chuẩn đầu ra ngoại ngữ |
| 21 | `p_ChuanDauRaTinHoc` | TEXT | Không | | Chuẩn đầu ra tin học |
| 22 | `p_HocPhiTaiVietNam` | NUMERIC | Không | | Học phí tại Việt Nam |
| 23 | `p_HocPhiTaiNuocNgoai` | NUMERIC | Không | | Học phí tại nước ngoài |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi đã cập nhật |

---

## II. [FN_Update_NamApDung](../functions/update/FN_Update_NamApDung.sql)

### Mô tả
Cập nhật danh sách đào tạo năm áp dụng.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi Năm áp dụng |
| 2 | `p_SoTinChiToiThieuTotNghiep` | INT | Không | | Số tín chỉ tối thiểu tốt nghiệp |
| 3 | `p_TongHocPhiToanKhoa` | NUMERIC | Không | | Tổng học phí toàn khóa |
| 4 | `p_NamApDung` | INT | Không | | Năm áp dụng |
| 5 | `p_ChiTieuTuyenSinhHangNam` | INT | Không | | Chỉ tiêu tuyển sinh hằng năm |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi đã cập nhật |

---

## III. [FN_Update_QuyetDinhCapPhep](../functions/update/FN_Update_QuyetDinhCapPhep.sql)

### Mô tả
Cập nhật quyết định cấp phép chương trình đào tạo chỉ dùng cho chương trình nước ngoài.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi Quyết định cấp phép |
| 2 | `p_MaLoaiQuyetDinh` | VARCHAR(2) | Không | [`DM_LoaiQuyetDinhCTDT(Ma)`](../../danh_muc/tables/DM_LoaiQuyetDinhCTDT.sql) | Mã loại quyết định |
| 3 | `p_SoQuyetDinh` | VARCHAR(100) | Không | | Số quyết định/văn bản phê duyệt |
| 4 | `p_NgayBanHanhQuyetDinh` | VARCHAR(10) | Không | | Ngày tháng năm ban hành quyết định/văn bản phê duyệt |
| 5 | `p_MaHinhThucDaoTao` | VARCHAR(10) | Không | [`DM_HinhThucDaoTao(Ma)`](../../danh_muc/tables/DM_HinhThucDaoTao.sql) | Mã hình thức đào tạo |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi đã cập nhật |

---

## IV. [FN_Update_ThongTinKiemDinh](../functions/update/FN_Update_ThongTinKiemDinh.sql)

### Mô tả
Cập nhật thông tin kiểm định của chương trình.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi Thông tin kiểm định |
| 2 | `p_MaKetQuaKiemDinh` | VARCHAR(2) | Không | [`DM_KetQuaKiemDinh(Ma)`](../../danh_muc/tables/DM_KetQuaKiemDinh.sql) | Mã kết quả kiểm định |
| 3 | `p_SoQuyetDinh` | VARCHAR(100) | Không | | Số quyết định |
| 4 | `p_NgayCapChungNhanKiemDinh` | VARCHAR(10) | Không | | Ngày tháng năm cấp chứng nhận kiểm định |
| 5 | `p_ThoiHanKiemDinh` | VARCHAR(10) | Không | | Thời hạn kiểm định |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi đã cập nhật |

---

## V. [FN_Update_GiaHan](../functions/update/FN_Update_GiaHan.sql)

### Mô tả
Cập nhật danh sách gia hạn chương trình đào tạo.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi Gia hạn |
| 2 | `p_NgayBanHanhVanBanGiaHan` | VARCHAR(10) | Không | | Ngày ban hành văn bản gia hạn |
| 3 | `p_GiaHanLanThu` | INT | Không | | Gia hạn lần thứ |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi đã cập nhật |

---

## VI. [FN_Update_NgonNguGiangDay](../functions/update/FN_Update_NgonNguGiangDay.sql)

### Mô tả
Cập nhật danh sách ngôn ngữ giảng dạy.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi Ngôn ngữ giảng dạy |
| 2 | `p_MaTrinhDoNgonNguDauVao` | INT | Không | [`DM_KhungNangLucNgoaiNgu(Ma)`](../../danh_muc/tables/DM_KhungNangLucNgoaiNgu.sql) | Mã trình độ ngôn ngữ đầu vào |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi đã cập nhật |

---
*Cập nhật lần cuối: 19/01/2026*
