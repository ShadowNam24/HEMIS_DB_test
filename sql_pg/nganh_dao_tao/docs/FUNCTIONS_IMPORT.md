# Functions Import PostgreSQL - Module Ngành đào tạo

Tài liệu chi tiết về các hàm Import dữ liệu cho module Ngành đào tạo.

## Tổng quan

| # | Function | Sheet | Mô tả |
|---|----------|-------|-------|
| 1 | [FN_Import_DanhSachNganh](#i-fn_import_danhsachnganh) | TT | Import danh sách ngành đào tạo |
| 2 | [FN_Import_ThongTinKhoiNganh](#ii-fn_import_thongtinkhoinganh) | KNDT | Import thông tin khối ngành |
| 3 | [FN_Import_ThongTinLinhVucDaoTao](#iii-fn_import_thongtinlinhvucdaotao) | LVDT | Import thông tin lĩnh vực đào tạo |
| 4 | [FN_Import_ThongTinNhomNganhDaoTao](#iv-fn_import_thongtinnhomnganhdaotao) | NNDT | Import thông tin nhóm ngành đào tạo |
| 5 | [FN_Import_LoaiHinhDaoTaoKhac](#v-fn_import_loaihinhdaotaokhac) | LHDT | Import danh sách các loại hình đào tạo khác được cho phép mở ngành |
| 6 | [FN_Import_DanhSachHinhThucDaoTao](#vi-fn_import_danhsachhinhthucdaotao) | HTDT | Import danh sách hình thức đào tạo |

---

## I. [FN_Import_DanhSachNganh](../functions/import/FN_Import_DanhSachNganh.sql)

### Mô tả
Import thông tin danh sách ngành đào tạo. Hàm thực hiện kiểm tra trùng lặp theo mã ngành đào tạo. Nếu đã tồn tại sẽ cập nhật (Update), nếu chưa sẽ thêm mới (Insert).

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_MaNganhDaoTao` | VARCHAR(20) | Có | [`DM_NganhDaoTao(Ma)`](../../danh_muc/tables/DM_NganhDaoTao.sql) | Mã ngành đào tạo |
| 2 | `p_SoQDMoNganh` | VARCHAR(100) | Có | | Số quyết định/văn bản cho phép mở ngành |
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
| 1 | `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `DanhSachNganh` |

---

## II. [FN_Import_ThongTinKhoiNganh](../functions/import/FN_Import_ThongTinKhoiNganh.sql)

### Mô tả
Import thông tin khối ngành. Nếu đã tồn tại sẽ trả về EXISTS, nếu chưa sẽ thêm mới.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_MaKhoiNganh` | VARCHAR(10) | Có | [`DM_KhoiNganh(Ma)`](../../danh_muc/tables/DM_KhoiNganh.sql) | Mã khối ngành đào tạo |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED`, `EXISTS` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `ThongTinKhoiNganh` |

---

## III. [FN_Import_ThongTinLinhVucDaoTao](../functions/import/FN_Import_ThongTinLinhVucDaoTao.sql)

### Mô tả
Import thông tin lĩnh vực đào tạo. Nếu đã tồn tại sẽ trả về EXISTS, nếu chưa sẽ thêm mới.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_MaKhoiNganh` | VARCHAR(10) | Có | [`DM_KhoiNganh(Ma)`](../../danh_muc/tables/DM_KhoiNganh.sql) | Mã khối ngành đào tạo |
| 2 | `p_MaLinhVucDaoTao` | INT | Có | [`DM_LinhVucDaoTao(Ma)`](../../danh_muc/tables/DM_LinhVucDaoTao.sql) | Mã lĩnh vực đào tạo |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED`, `EXISTS` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `ThongTinLinhVucDaoTao` |

---

## IV. [FN_Import_ThongTinNhomNganhDaoTao](../functions/import/FN_Import_ThongTinNhomNganhDaoTao.sql)

### Mô tả
Import thông tin nhóm ngành đào tạo. Nếu đã tồn tại sẽ trả về EXISTS, nếu chưa sẽ thêm mới.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_MaLinhVucDaoTao` | INT | Có | [`DM_LinhVucDaoTao(Ma)`](../../danh_muc/tables/DM_LinhVucDaoTao.sql) | Mã lĩnh vực đào tạo |
| 2 | `p_MaNhomNganh` | VARCHAR(10) | Có | [`DM_NhomNganh(Ma)`](../../danh_muc/tables/DM_NhomNganh.sql) | Mã nhóm ngành đào tạo |
| 3 | `p_MaNganhDaoTao` | VARCHAR(20) | Có | [`DM_NganhDaoTao(Ma)`](../../danh_muc/tables/DM_NganhDaoTao.sql) | Mã ngành đào tạo |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED`, `EXISTS` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `ThongTinNhomNganhDaoTao` |

---

## V. [FN_Import_LoaiHinhDaoTaoKhac](../functions/import/FN_Import_LoaiHinhDaoTaoKhac.sql)

### Mô tả
Import thông tin loại hình đào tạo khác. Nếu đã tồn tại sẽ cập nhật (Update), nếu chưa sẽ thêm mới (Insert).

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_MaNganhDaoTao` | VARCHAR(20) | Có | [`DM_NganhDaoTao(Ma)`](../../danh_muc/tables/DM_NganhDaoTao.sql) | Mã ngành đào tạo |
| 2 | `p_MaLoaiHinhDaoTao` | INT | Có | [`DM_LoaiHinhDaoTao(Ma)`](../../danh_muc/tables/DM_LoaiHinhDaoTao.sql) | Loại hình đào tạo |
| 3 | `p_SoQDChoPhep` | VARCHAR(100) | Không | | Số quyết định/văn bản cho phép |
| 4 | `p_NgayQDChoPhep` | VARCHAR(10) | Không | | Ngày tháng năm ban hành quyết định/văn bản cho phép |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `LoaiHinhDaoTaoKhac` |

---

## VI. [FN_Import_DanhSachHinhThucDaoTao](../functions/import/FN_Import_DanhSachHinhThucDaoTao.sql)

### Mô tả
Import thông tin hình thức đào tạo của ngành. Nếu đã tồn tại sẽ cập nhật (Update), nếu chưa sẽ thêm mới (Insert).

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_MaNganhDaoTao` | VARCHAR(20) | Có | [`DM_NganhDaoTao(Ma)`](../../danh_muc/tables/DM_NganhDaoTao.sql) | Mã ngành đào tạo |
| 2 | `p_MaHinhThucDaoTaoTheoHTTS` | INT | Có | [`DM_HinhThucDaoTaoTheoHTTS(Ma)`](../../danh_muc/tables/DM_HinhThucDaoTaoTheoHTTS.sql) | Hình thức đào tạo |
| 3 | `p_KeHoachDaoTaoChuan` | DECIMAL(5,2) | Có | | Kế hoạch đào tạo chuẩn |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR|...` |
| 2 | `ID` | INT | ID bản ghi `DanhSachHinhThucDaoTao` |

---
*Cập nhật lần cuối: 18/01/2026*