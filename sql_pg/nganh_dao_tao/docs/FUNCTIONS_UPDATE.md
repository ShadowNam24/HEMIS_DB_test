# Functions Update PostgreSQL - Module Ngành đào tạo

Tài liệu chi tiết về các hàm Update dữ liệu cho module Ngành đào tạo.
Các hàm Update thường yêu cầu ID của bản ghi cần cập nhật và các tham số tùy chọn tương ứng với các trường dữ liệu. Nếu tham số được truyền vào là `NULL` (hoặc rỗng đối với chuỗi), giá trị cũ trong cơ sở dữ liệu sẽ được giữ nguyên (không thay đổi).

## Tổng quan

| # | Function | Sheet | Mô tả |
|---|----------|-------|-------|
| 1 | [FN_Update_DanhSachNganh](#i-fn_update_danhsachnganh) | TT | Cập nhật danh sách ngành đào tạo |
| 2 | [FN_Update_ThongTinKhoiNganh](#ii-fn_update_thongtinkhoinganh) | KNDT | Cập nhật thông tin khối ngành |
| 3 | [FN_Update_ThongTinLinhVucDaoTao](#iii-fn_update_thongtinlinhvucdaotao) | LVDT | Cập nhật thông tin lĩnh vực đào tạo |
| 4 | [FN_Update_ThongTinNhomNganhDaoTao](#iv-fn_update_thongtinnhomnganhdaotao) | NNDT | Cập nhật thông tin nhóm ngành đào tạo |
| 5 | [FN_Update_LoaiHinhDaoTaoKhac](#v-fn_update_loaihinhdaotaokhac) | LHDT | Cập nhật danh sách các loại hình đào tạo khác được cho phép mở ngành |
| 6 | [FN_Update_DanhSachHinhThucDaoTao](#vi-fn_update_danhsachhinhthucdaotao) | HTDT | Cập nhật danh sách hình thức đào tạo |

---

## I. [FN_Update_DanhSachNganh](../functions/update/FN_Update_DanhSachNganh.sql)

### Mô tả
Cập nhật thông tin danh sách ngành đào tạo.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_DanhSachNganhID` | INT | Có | | ID bản ghi Danh sách ngành đào tạo |
| 2 | `p_SoQDMoNganh` | VARCHAR(100) | Không | | Số quyết định/văn bản cho phép mở ngành |
| 3 | `p_NgayQDMoNganh` | VARCHAR(10) | Không | | Ngày tháng năm ban hành quyết định/văn bản cho phép mở ngành |
| 4 | `p_MaNganhMoLanDau` | VARCHAR(20) | Không | | Mã ngành mở lần đầu |
| 5 | `p_TenNganhMoLanDau` | VARCHAR(500) | Không | | Tên ngành mở lần đầu |
| 6 | `p_CoQuanBanHanh` | VARCHAR(500) | Không | | Cơ quan ban hành |
| 7 | `p_NguoiKy` | VARCHAR(200) | Không | | Người ký |
| 8 | `p_SoQDDoiTenNganh` | VARCHAR(100) | Không | | Số quyết định/văn bản cho phép đổi tên ngành |
| 9 | `p_NgayQDDoiTenNganh` | VARCHAR(10) | Không | | Ngày tháng năm ban hành quyết định/văn bản cho phép đổi tên ngành |
| 10 | `p_MaDaoTaoChuyenNgu` | INT | Không | [`DM_LuaChon(Ma)`](../../danh_muc/tables/DM_LuaChon.sql) | Mã lựa chọn hình thức đào tạo theo chuyên ngữ |
| 11 | `p_NamBatDauDaoTao` | INT | Không | | Năm bắt đầu đào tạo |
| 12 | `p_MaQuyetDinhTuChu` | VARCHAR(2) | Không | [`DM_QuyetDinhTuChu(Ma)`](../../danh_muc/tables/DM_QuyetDinhTuChu.sql) | Mã quyết định tự chủ |
| 13 | `p_MaTuChuMoNganh` | VARCHAR(2) | Không | [`DM_TuChuMoNganh(Ma)`](../../danh_muc/tables/DM_TuChuMoNganh.sql) | Mã tự chủ mở ngành |
| 14 | `p_KeHoachDTThacSiTienSi` | INT | Không | | Kế hoạch đào tạo chuẩn thạc sĩ, tiến sĩ |
| 15 | `p_NamTuyenSinhGanNhat` | INT | Không | | Năm tuyển sinh và đào tạo gần nhất |
| 16 | `p_TongKeHoachDTChuan` | INT | Không | | Tổng kế hoạch đào tạo chuẩn của ngành |
| 17 | `p_MaUuTienDaoTaoNhanLuc` | INT | Không | [`DM_LuaChon(Ma)`](../../danh_muc/tables/DM_LuaChon.sql) | Mã lựa chọn ưu tiên đào tạo nhân lực Du lịch/CNTT |
| 18 | `p_NamBatDauUuTien` | INT | Không | | Năm bắt đầu thực hiện ưu tiên đào tạo nhân lực Du lịch/CNTT |
| 19 | `p_SoQDDaoTaoTuXa` | VARCHAR(100) | Không | | Số quyết định đào tạo từ xa |
| 20 | `p_NgayQDDaoTaoTuXa` | VARCHAR(10) | Không | | Ngày quyết định đào tạo từ xa |
| 21 | `p_NamBatDauDaoTaoTuXa` | INT | Không | | Năm bắt đầu đào tạo từ xa |
| 22 | `p_MaLienKetNuocNgoai` | INT | Không | [`DM_LuaChon(Ma)`](../../danh_muc/tables/DM_LuaChon.sql) | Mã lựa chọn ngành đào tạo liên kết nước ngoài |
| 23 | `p_MaTrangThaiDaoTao` | INT | Không | [`DM_TrangThaiDaoTao(Ma)`](../../danh_muc/tables/DM_TrangThaiDaoTao.sql) | Mã trạng thái đào tạo |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi đã cập nhật |

---

## II. [FN_Update_ThongTinKhoiNganh](../functions/update/FN_Update_ThongTinKhoiNganh.sql)

### Mô tả
Cập nhật thông tin khối ngành.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi Thông tin khối ngành |
| 2 | `p_MaKhoiNganh` | VARCHAR(10) | Không | [`DM_KhoiNganh(Ma)`](../../danh_muc/tables/DM_KhoiNganh.sql) | Mã khối ngành đào tạo |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi đã cập nhật |

---

## III. [FN_Update_ThongTinLinhVucDaoTao](../functions/update/FN_Update_ThongTinLinhVucDaoTao.sql)

### Mô tả
Cập nhật thông tin lĩnh vực đào tạo.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi Thông tin lĩnh vực đào tạo |
| 2 | `p_MaKhoiNganh` | VARCHAR(10) | Không | [`DM_KhoiNganh(Ma)`](../../danh_muc/tables/DM_KhoiNganh.sql) | Mã khối ngành đào tạo |
| 3 | `p_MaLinhVucDaoTao` | INT | Không | [`DM_LinhVucDaoTao(Ma)`](../../danh_muc/tables/DM_LinhVucDaoTao.sql) | Mã lĩnh vực đào tạo |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi đã cập nhật |

---

## IV. [FN_Update_ThongTinNhomNganhDaoTao](../functions/update/FN_Update_ThongTinNhomNganhDaoTao.sql)

### Mô tả
Cập nhật thông tin nhóm ngành đào tạo.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi Thông tin nhóm ngành đào tạo |
| 2 | `p_MaLinhVucDaoTao` | INT | Không | [`DM_LinhVucDaoTao(Ma)`](../../danh_muc/tables/DM_LinhVucDaoTao.sql) | Mã lĩnh vực đào tạo |
| 3 | `p_MaNhomNganh` | VARCHAR(10) | Không | [`DM_NhomNganh(Ma)`](../../danh_muc/tables/DM_NhomNganh.sql) | Mã nhóm ngành đào tạo |
| 4 | `p_MaNganhDaoTao` | VARCHAR(20) | Không | [`DM_NganhDaoTao(Ma)`](../../danh_muc/tables/DM_NganhDaoTao.sql) | Mã ngành đào tạo |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi đã cập nhật |

---

## V. [FN_Update_LoaiHinhDaoTaoKhac](../functions/update/FN_Update_LoaiHinhDaoTaoKhac.sql)

### Mô tả
Cập nhật thông tin loại hình đào tạo khác.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi danh sách các loại hình đào tạo khác được cho phép mở ngành |
| 2 | `p_SoQDChoPhep` | VARCHAR(100) | Không | | Số quyết định/văn bản cho phép |
| 3 | `p_NgayQDChoPhep` | VARCHAR(10) | Không | | Ngày tháng năm ban hành quyết định/văn bản cho phép |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi đã cập nhật |

---

## VI. [FN_Update_DanhSachHinhThucDaoTao](../functions/update/FN_Update_DanhSachHinhThucDaoTao.sql)

### Mô tả
Cập nhật thông tin hình thức đào tạo.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi danh sách hình thức đào tạo |
| 2 | `p_KeHoachDaoTaoChuan` | DECIMAL(5,2) | Không | | Kế hoạch đào tạo chuẩn |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `UPDATED` hoặc `NOT_FOUND` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi đã cập nhật |

---
*Cập nhật lần cuối: 18/01/2026*