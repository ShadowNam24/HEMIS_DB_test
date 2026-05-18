# Functions Update PostgreSQL - Module Cán bộ

Tài liệu chi tiết về các hàm Update dữ liệu cho module Cán bộ.

## Tổng quan

| # | Function | Mô tả |
|---|----------|-------|
| 1 | [FN_Update_CanBo](#i-fn_update_canbo) | Update danh sách đội ngũ |
| 2 | [FN_Update_DonViCongTac](#ii-fn_update_donvicongtac) | Update danh sách đơn vị công tác/ phòng ban của cán bộ/ giảng viên |
| 3 | [FN_Update_GiaoVienQPAN](#iii-fn_update_giaovienqpan) | Update giáo viên QPAN |
| 4 | [FN_Update_GiangVienNuocNgoai](#iv-fn_update_giangviennuocngoai) | Update giảng viên nước ngoài giảng dạy tại Việt Nam |
| 5 | [FN_Update_LinhVucNghienCuuCanBo](#v-fn_update_linhvucnghiencuucanbo) | Update lĩnh vực nghiên cứu của cán bộ/ giảng viên |
| 6 | [FN_Update_QuaTrinhCongTac](#vi-fn_update_quatrinhcongtac) | Update quá trình công tác của cán bộ/ giảng viên |
| 7 | [FN_Update_NganhGiangDay](#vii-fn_update_nganhgiangday) | Update danh sách ngành giảng dạy của cán bộ/ giảng viên |
| 8 | [FN_Update_TrinhDoTiengDanToc](#viii-fn_update_trinhdotiengdantoc) | Update trình độ tiếng dân tộc |
| 9 | [FN_Update_DonViThinhGiang](#ix-fn_update_donvithinhgiang) | Update danh sách đơn vị thỉnh giảng của cán bộ/ giảng viên |
| 10 | [FN_Update_PhuCap](#x-fn_update_phucap) | Update phụ cấp |
| 11 | [FN_Update_DienBienLuong](#xi-fn_update_dienbienluong) | Update diễn biến lương |
| 12 | [FN_Update_QuaTrinhDaoTao](#xii-fn_update_quatrinhdaotao) | Update danh sách quá trình đào tạo của cán bộ/ giảng viên |
| 13 | [FN_Update_BoiDuongTapHuan](#xiii-fn_update_boiduongtaphuan) | Update danh sách khóa bồi dưỡng tập huấn tham gia của cán bộ/ giảng viên |
| 14 | [FN_Update_HuongDanHocVien](#xiv-fn_update_huongdanhocvien) | Update danh sách cán bộ/ giảng viên hướng dẫn thành công SV/HV/NCS |
| 15 | [FN_Update_KhenThuongCanBo](#xv-fn_update_khenthuongcanbo) | Update danh hiệu thi đua, giải thưởng, khen thưởng cán bộ/ giảng viên |
| 16 | [FN_Update_KyLuatCanBo](#xvi-fn_update_kyluatcanbo) | Update danh sách kỷ luật cán bộ/ giảng viên |
| 17 | [FN_Update_DanhGiaXepLoai](#xvii-fn_update_danhgiaxeploai) | Update đánh giá xếp loại cán bộ, giảng viên |
| 18 | [FN_Update_HopDongLaoDong](#xviii-fn_update_hopdonglaodong) | Update danh sách hợp đồng |
| 19 | [FN_Update_HopDongThinhGiang](#xix-fn_update_hopdongthinhgiang) | Update danh sách hợp đồng thỉnh giảng |
| 20 | [FN_Update_DoiTuongChinhSachCanBo](#xx-fn_update_doituongchinhsachcanbo) | Update đối tượng chính sách |
| 21 | [FN_Update_ChucDanhKhoaHocCanBo](#xxi-fn_update_chucdanhkhoahoccanbo) | Update chức danh khoa học của cán bộ giảng viên |
| 22 | [FN_Update_NganhDungTenGiangDay](#xxii-fn_update_nganhdungtengiangday) | Update ngành đứng tên giảng dạy |

---

## I. [FN_Update_CanBo](../functions/update/FN_Update_CanBo.sql)

### Mô tả
Update danh sách đội ngũ.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |
| 2 | `p_Ho` | VARCHAR(100) | Có | | Họ |
| 3 | `p_Ten` | VARCHAR(50) | Có | | Tên |
| 4 | `p_NgaySinh` | DATE | Có | | Ngày sinh |
| 5 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/ Hộ chiếu |
| 6 | `p_MaGioiTinh` | VARCHAR(2) | Có | [`DM_GioiTinh(Ma)`](../../danh_muc/tables/DM_GioiTinh.sql) | Mã giới tính |
| 7 | `p_MaQuocTich` | VARCHAR(10) | Có | [`DM_QuocTich(Ma)`](../../danh_muc/tables/DM_QuocTich.sql) | Mã quốc tịch |
| 8 | `p_MaDanToc` | INT | Có | [`DM_DanToc(Ma)`](../../danh_muc/tables/DM_DanToc.sql) | Mã dân tộc |
| 9 | `p_MaChucVu` | VARCHAR(10) | Có | [`DM_ChucVu(Ma)`](../../danh_muc/tables/DM_ChucVu.sql) | Mã chức vụ công tác |
| 10 | `p_MaChucDanhNgheNghiep` | INT | Có | [`DM_ChucDanhNgheNghiep(Ma)`](../../danh_muc/tables/DM_ChucDanhNgheNghiep.sql) | Mã chức danh nghề nghiệp |
| 11 | `p_MaTrinhDoDaoTao` | INT | Có | [`DM_TrinhDoDaoTao(Ma)`](../../danh_muc/tables/DM_TrinhDoDaoTao.sql) | Mã trình độ đào tạo (cao nhất) |
| 12 | `p_TenNganhVanBang` | VARCHAR(500) | Có | | Tên ngành, chuyên môn ghi trên văn bằng |
| 13 | `p_MaTrangThaiCanBo` | INT | Có | [`DM_TrangThaiCanBo(Ma)`](../../danh_muc/tables/DM_TrangThaiCanBo.sql) | Mã trạng thái làm việc |
| 14 | `p_NgayTuyenDung` | DATE | Có | | Ngày tuyển dụng |
| 15 | `p_MaCanBo` | VARCHAR(50) | Không | | Mã cán bộ |
| 16 | `p_Email` | VARCHAR(100) | Không | | Email |
| 17 | `p_DienThoai` | VARCHAR(20) | Không | | Điện thoại |
| 18 | `p_SoSoBaoHiem` | VARCHAR(50) | Không | | Số sổ bảo hiểm xã hội |
| 19 | `p_MaTonGiao` | VARCHAR(2) | Không | [`DM_TonGiao(Ma)`](../../danh_muc/tables/DM_TonGiao.sql) | Mã tôn giáo |
| 20 | `p_MaTinhCuTru` | INT | Không | [`DM_TinhThanhPho(ID)`](../../danh_muc/tables/DM_TinhThanhPho.sql) | Mã tỉnh/ thành phố nơi cư trú |
| 21 | `p_MaXaPhuongCuTru` | INT | Không | [`DM_XaPhuong(ID)`](../../danh_muc/tables/DM_XaPhuong.sql) | Mã xã/ phường nơi cư trú |
| 22 | `p_MaChucDanhKhoaHoc` | INT | Không | [`DM_ChucDanhKhoaHoc(Ma)`](../../danh_muc/tables/DM_ChucDanhKhoaHoc.sql) | Mã chức danh khoa học |
| 23 | `p_MaChucDanhGiangVien` | INT | Không | [`DM_ChucDanhGiangVien(Ma)`](../../danh_muc/tables/DM_ChucDanhGiangVien.sql) | Mã chức danh giảng viên |
| 24 | `p_MaChucDanhNghienCuuKH` | VARCHAR(10) | Không | [`DM_ChucDanhNghienCuuKhoaHoc(Ma)`](../../danh_muc/tables/DM_ChucDanhNghienCuuKhoaHoc.sql) | Mã chức danh nghiên cứu khoa học |
| 25 | `p_MaNgach` | VARCHAR(20) | Không | [`DM_Ngach(Ma)`](../../danh_muc/tables/DM_Ngach.sql) | Mã ngạch/hạng công chức, viên chức |
| 26 | `p_MaChuyenMonDaoTao` | VARCHAR(20) | Không | [`DM_NganhDaoTao(Ma)`](../../danh_muc/tables/DM_NganhDaoTao.sql) | Mã chuyên môn đào tạo |
| 27 | `p_BacSiChuyenKhoaI` | BOOLEAN | Không | | Bác sĩ/ Dược sĩ chuyên khoa I |
| 28 | `p_BacSiChuyenKhoaII` | BOOLEAN | Không | | Bác sĩ/ Dược sĩ chuyên khoa II |
| 29 | `p_MaNgoaiNgu` | VARCHAR(10) | Không | [`DM_NgoaiNgu(Ma)`](../../danh_muc/tables/DM_NgoaiNgu.sql) | Mã ngoại ngữ |
| 30 | `p_MaKhungNangLucNN` | INT | Không | [`DM_KhungNangLucNgoaiNgu(Ma)`](../../danh_muc/tables/DM_KhungNangLucNgoaiNgu.sql) | Mã khung năng lực ngoại ngữ |
| 31 | `p_MaTrinhDoLLCT` | VARCHAR(10) | Không | [`DM_TrinhDoLyLuanChinhTri(Ma)`](../../danh_muc/tables/DM_TrinhDoLyLuanChinhTri.sql) | Mã trình độ lý luận chính trị |
| 32 | `p_MaTrinhDoQLNN` | VARCHAR(10) | Không | [`DM_TrinhDoQuanLyNhaNuoc(Ma)`](../../danh_muc/tables/DM_TrinhDoQuanLyNhaNuoc.sql) | Mã trình độ quản lý nhà nước |
| 33 | `p_MaTrinhDoTinHoc` | VARCHAR(10) | Không | [`DM_TrinhDoTinHoc(Ma)`](../../danh_muc/tables/DM_TrinhDoTinHoc.sql) | Mã trình độ tin học |
| 34 | `p_ChungChiSuPhamGV` | BOOLEAN | Không | | Chứng chỉ sư phạm giảng viên |
| 35 | `p_NgayChuyenTrangThai` | DATE | Không | | Ngày chuyển trạng thái |
| 36 | `p_SoQDTrangThai` | VARCHAR(100) | Không | | Số quyết định(Nghỉ hưu/Nghỉ việc/Chuyển đến...) |
| 37 | `p_NgayQDTrangThai` | DATE | Không | | Ngày quyết định(Nghỉ hưu/Nghỉ việc/Chuyển đến...) |
| 38 | `p_HinhThucChuyenDen` | VARCHAR(200) | Không | | Hình thức chuyển đến |
| 39 | `p_NgayKetThucTamNghi` | DATE | Không | | Ngày kết thúc tạm nghỉ |
| 40 | `p_CoQuanCongTac` | VARCHAR(500) | Không | | Cơ quan công tác |
| 41 | `p_NgayVaoDang` | DATE | Không | | Ngày vào đảng |
| 42 | `p_NgayVaoDangChinhThuc` | DATE | Không | | Ngày vào đảng chính thức |
| 43 | `p_NgayNhapNgu` | DATE | Không | | Ngày nhập ngũ |
| 44 | `p_NgayXuatNgu` | DATE | Không | | Ngày xuất ngũ |
| 45 | `p_MaHangThuongBinh` | INT | Không | [`DM_HangThuongBinh(Ma)`](../../danh_muc/tables/DM_HangThuongBinh.sql) | Mã thương binh hạng |
| 46 | `p_MaHoGiaDinhChinhSach` | INT | Không | [`DM_HoGiaDinhChinhSach(Ma)`](../../danh_muc/tables/DM_HoGiaDinhChinhSach.sql) | Mã gia đình chính sách |
| 47 | `p_LaCongChuc` | BOOLEAN | Không | | Là công chức |
| 48 | `p_LaVienChuc` | BOOLEAN | Không | | Là viên chức |
| 49 | `p_CoDayMacLenin` | BOOLEAN | Không | | Có dạy môn Mác-Lenin |
| 50 | `p_CoDaySuPham` | BOOLEAN | Không | | Có dạy môn sư phạm |
| 51 | `p_SoGiayPhepLaoDong` | VARCHAR(100) | Không | | Số giấy phép lao động (GV người nước ngoài) |
| 52 | `p_GiayPhepTuNgay` | DATE | Không | | Từ ngày (GV người nước ngoài) |
| 53 | `p_GiayPhepDenNgay` | DATE | Không | | Đến ngày (GV người nước ngoài) |
| 54 | `p_NganhThamGiaDTTX` | VARCHAR(200) | Không | | Ngành tham gia đào tạo từ xa |
| 55 | `p_ThoiGianHoTroDTTX` | VARCHAR(50) | Không | | Thời gian tham gia, hỗ trợ chuyên trách về ĐTTX(ngày/tháng) |
| 56 | `p_ThoiGianThamGiaDTTXTuan` | VARCHAR(50) | Không | |Thời gian tham gia ĐTTX/ tuần(số giờ trung bình) |
| 57 | `p_DiaChiHoTroDTTX` | VARCHAR(500) | Không | | Địa chỉ quản lý, hỗ trợ ĐTTX |
| 58 | `p_ThamNienCongTac` | VARCHAR(50) | Không | | Thâm niên công tác (Giảng viên thỉnh giảng) |
| 59 | `p_TenDoanhNghiepThinhGiang` | VARCHAR(500) | Không | | Tên doanh nghiệp (Giảng viên thỉnh giảng) |
| 60 | `p_KinhNghiemGiangDay` | VARCHAR(500) | Không | | Kinh nghiệm giảng dạy |
| 61 | `p_DapUngThongTu03` | BOOLEAN | Không | | Giảng viên đáp ứng điều 5 mục 5 thông tư số 03/2022/TT-BGDĐT |
| 62 | `p_CoChoLamViecRieng` | BOOLEAN | Không | | Có chỗ làm việc riêng(>= 6m2) |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## II. [FN_Update_DonViCongTac](../functions/update/FN_Update_DonViCongTac.sql)

### Mô tả
Update danh sách đơn vị công tác/ phòng ban của cán bộ/ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |
| 2 | `p_CanBoID` | INT | Có | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | `p_MaPhongBan` | VARCHAR(50) | Có | | Mã phòng ban, đơn vị |
| 4 | `p_MaChucVu` | VARCHAR(10) | Có | [`DM_ChucVu(Ma)`](../../danh_muc/tables/DM_ChucVu.sql) | Mã chức vụ công tác |
| 5 | `p_MaHinhThucBoNhiem` | INT | Không | [`DM_HinhThucBoNhiem(Ma)`](../../danh_muc/tables/DM_HinhThucBoNhiem.sql) | Mã hình thức bổ nhiệm |
| 6 | `p_SoQuyetDinh` | VARCHAR(100) | Không | | Số quyết định |
| 7 | `p_NgayQuyetDinh` | DATE | Không | | Ngày quyết định |
| 8 | `p_LaDonViChinh` | BOOLEAN | Không | | Là đơn vị chính |
| 9 | `p_LaDonViGiangDay` | BOOLEAN | Không | | Là đơn vị giảng dạy |
| 10 | `p_HieuLucTuNgay` | DATE | Không | | Hiệu lực từ ngày tháng năm |
| 11 | `p_HieuLucDenNgay` | DATE | Không | | Hiệu lực đến ngày tháng năm |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## III. [FN_Update_GiaoVienQPAN](../functions/update/FN_Update_GiaoVienQPAN.sql)

### Mô tả
Update giáo viên QPAN.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |
| 2 | `p_CanBoID` | INT | Có | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | `p_NamBatDauBietPhai` | INT | Có | | Năm bắt đầu biệt phái |
| 4 | `p_MaLoaiGVQuocPhong` | INT | Có | [`DM_LoaiGiangVienQuocPhong(Ma)`](../../danh_muc/tables/DM_LoaiGiangVienQuocPhong.sql) | Mã loại giảng viên GDQPAN |
| 5 | `p_SoNamBietPhai` | INT | Không | | Số năm biệt phái |
| 6 | `p_MaDaoTaoGDQPAN` | INT | Không | [`DM_DaoTaoGDQPAN(Ma)`](../../danh_muc/tables/DM_DaoTaoGDQPAN.sql) | Mã đào tạo GDQPAN |
| 7 | `p_MaQuanHam` | VARCHAR(10) | Không | [`DM_QuanHam(Ma)`](../../danh_muc/tables/DM_QuanHam.sql) | Mã quân hàm |
| 8 | `p_SoTruongCongTac` | VARCHAR(500) | Không | | Sở trường công tác |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## IV. [FN_Update_GiangVienNuocNgoai](../functions/update/FN_Update_GiangVienNuocNgoai.sql)

### Mô tả
Update giảng viên nước ngoài giảng dạy tại Việt Nam.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |
| 2 | `p_CanBoID` | INT | Có | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | `p_MaNoiDungHoatDongTaiVN` | INT | Có | [`DM_NoiDungHoatDongTaiVN(Ma)`](../../danh_muc/tables/DM_NoiDungHoatDongTaiVN.sql) | Mã nội dung hoạt động tại Việt Nam |
| 4 | `p_CoQuanChuQuanNuocNgoai` | VARCHAR(500) | Không | | Cơ quan chủ quản nước ngoài |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## V. [FN_Update_LinhVucNghienCuuCanBo](../functions/update/FN_Update_LinhVucNghienCuuCanBo.sql)

### Mô tả
Update lĩnh vực nghiên cứu của cán bộ/ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |
| 2 | `p_CanBoID` | INT | Có | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | `p_MaLinhVucNghienCuu` | INT | Có | [`DM_LinhVucNghienCuu(Ma)`](../../danh_muc/tables/DM_LinhVucNghienCuu.sql) | Mã lĩnh vực nghiên cứu |
| 4 | `p_LaLinhVucChuyenSau` | BOOLEAN | Không | | Là lĩnh vực nghiên cứu chuyên sâu |
| 5 | `p_SoNamNghienCuu` | INT | Không | | Số năm nghiên cứu |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## VI. [FN_Update_QuaTrinhCongTac](../functions/update/FN_Update_QuaTrinhCongTac.sql)

### Mô tả
Update quá trình công tác của cán bộ/ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |
| 2 | `p_CanBoID` | INT | Có | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | `p_TuThangNam` | DATE | Có | | Từ tháng năm |
| 4 | `p_DenThangNam` | DATE | Có | | Đến tháng năm |
| 5 | `p_MaChucVu` | VARCHAR(10) | Có | [`DM_ChucVu(Ma)`](../../danh_muc/tables/DM_ChucVu.sql) | Mã chức vụ công tác |
| 6 | `p_MaChucDanhGiangVien` | INT | Không | [`DM_ChucDanhGiangVien(Ma)`](../../danh_muc/tables/DM_ChucDanhGiangVien.sql) | Mã chức danh giảng viên |
| 7 | `p_DonViCongTac` | VARCHAR(500) | Không | | Đơn vị công tác |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## VII. [FN_Update_NganhGiangDay](../functions/update/FN_Update_NganhGiangDay.sql)

### Mô tả
Update danh sách ngành giảng dạy của cán bộ/ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |
| 2 | `p_CanBoID` | INT | Có | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | `p_MaTrinhDoGiangDay` | INT | Có | [`DM_TrinhDoDaoTao(Ma)`](../../danh_muc/tables/DM_TrinhDoDaoTao.sql) | Mã trình độ giảng dạy |
| 4 | `p_MaNganhGiangDay` | VARCHAR(20) | Có | [`DM_NganhDaoTao(Ma)`](../../danh_muc/tables/DM_NganhDaoTao.sql) | Mã ngành giảng dạy |
| 5 | `p_LaNganhChinh` | BOOLEAN | Không | | Là ngành chính |
| 6 | `p_DonViThinhGiang` | VARCHAR(500) | Không | | Đơn vị thỉnh giảng |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## VIII. [FN_Update_TrinhDoTiengDanToc](../functions/update/FN_Update_TrinhDoTiengDanToc.sql)

### Mô tả
Update trình độ tiếng dân tộc.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |
| 2 | `p_CanBoID` | INT | Có | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | `p_MaTiengDanToc` | INT | Có | [`DM_TiengDanToc(Ma)`](../../danh_muc/tables/DM_TiengDanToc.sql) | Mã tiếng dân tộc |
| 4 | `p_MaKhungTrinhDo` | INT | Không | [`DM_KhungNangLucNgoaiNgu(Ma)`](../../danh_muc/tables/DM_KhungNangLucNgoaiNgu.sql) | Mã khung trình độ |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## IX. [FN_Update_DonViThinhGiang](../functions/update/FN_Update_DonViThinhGiang.sql)

### Mô tả
Update danh sách đơn vị thỉnh giảng của cán bộ/ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |
| 2 | `p_CanBoID` | INT | Có | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | `p_ThoiGianBatDau` | DATE | Có | | Thời gian bắt đầu |
| 4 | `p_ThoiGianKetThuc` | DATE | Có | | Thời gian kết thúc |
| 5 | `p_ThamNienGiangDay` | INT | Có | | Thâm niên giảng dạy (Số năm) |
| 6 | `p_TenDonViThinhGiang` | VARCHAR(500) | Không | | Đơn vị thỉnh giảng |
| 7 | `p_SoHopDongThinhGiang` | VARCHAR(100) | Không | | Số hợp đồng thỉnh giảng |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## X. [FN_Update_PhuCap](../functions/update/FN_Update_PhuCap.sql)

### Mô tả
Update phụ cấp.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |
| 2 | `p_CanBoID` | INT | Có | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | `p_MaBacLuong` | INT | Có | [`DM_BacLuong(Ma)`](../../danh_muc/tables/DM_BacLuong.sql) | Mã bậc lương |
| 4 | `p_NgayHuongLuong` | DATE | Có | | Ngày tháng năm hưởng lương |
| 5 | `p_PhuCapThuHutNghe` | DECIMAL(5,2) | Không | | Phụ cấp thu hút nghề |
| 6 | `p_PhuCapThamNien` | DECIMAL(5,2) | Không | | Phụ cấp thâm niên |
| 7 | `p_PhuCapUuDaiNghe` | DECIMAL(5,2) | Không | | Phụ cấp ưu đãi nghề |
| 8 | `p_PhuCapChucVu` | DECIMAL(5,2) | Không | | Phụ cấp chức vụ |
| 9 | `p_PhuCapDocHai` | DECIMAL(5,2) | Không | | Phụ cấp độc hại |
| 10 | `p_PhuCapKhac` | DECIMAL(5,2) | Không | | Phụ cấp khác |
| 11 | `p_PhanTramVuotKhung` | DECIMAL(5,2) | Không | | Phần trăm vượt khung |
| 12 | `p_MaHeSoLuong` | INT | Không | [`DM_HeSoLuong(Ma)`](../../danh_muc/tables/DM_HeSoLuong.sql) | Mã hệ số lương |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## XI. [FN_Update_DienBienLuong](../functions/update/FN_Update_DienBienLuong.sql)

### Mô tả
Update diễn biến lương.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |
| 2 | `p_CanBoID` | INT | Có | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | `p_MaTrinhDoDaoTao` | INT | Có | [`DM_TrinhDoDaoTao(Ma)`](../../danh_muc/tables/DM_TrinhDoDaoTao.sql) | Mã trình độ đào tạo |
| 4 | `p_NgayThangNam` | DATE | Không | | Ngày tháng năm |
| 5 | `p_MaBacLuong` | INT | Không | [`DM_BacLuong(Ma)`](../../danh_muc/tables/DM_BacLuong.sql) | Mã bậc lương |
| 6 | `p_MaHeSoLuong` | INT | Không | [`DM_HeSoLuong(Ma)`](../../danh_muc/tables/DM_HeSoLuong.sql) | Mã hệ số lương |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## XII. [FN_Update_QuaTrinhDaoTao](../functions/update/FN_Update_QuaTrinhDaoTao.sql)

### Mô tả
Update danh sách quá trình đào tạo của cán bộ/ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |
| 2 | `p_CanBoID` | INT | Có | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | `p_MaTrinhDoDaoTao` | INT | Có | [`DM_TrinhDoDaoTao(Ma)`](../../danh_muc/tables/DM_TrinhDoDaoTao.sql) | Mã trình độ đào tạo |
| 4 | `p_CoSoDaoTao` | VARCHAR(500) | Có | | Cơ sở đào tạo |
| 5 | `p_ThoiGianBatDau` | DATE | Có | | Thời gian bắt đầu |
| 6 | `p_MaQuocGiaDaoTao` | VARCHAR(10) | Không | [`DM_QuocTich(Ma)`](../../danh_muc/tables/DM_QuocTich.sql) | Mã quốc gia đào tạo |
| 7 | `p_ThoiGianKetThuc` | DATE | Không | | Thời gian kết thúc |
| 8 | `p_MaNganhDaoTao` | VARCHAR(20) | Không | [`DM_NganhDaoTao(Ma)`](../../danh_muc/tables/DM_NganhDaoTao.sql) | Mã ngành đào tạo |
| 9 | `p_NamTotNghiep` | INT | Không | | Năm tốt nghiệp |
| 10 | `p_MaLoaiHinhDaoTao` | INT | Không | [`DM_LoaiHinhDaoTao(Ma)`](../../danh_muc/tables/DM_LoaiHinhDaoTao.sql) | Mã loại hình đào tạo |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## XIII. [FN_Update_BoiDuongTapHuan](../functions/update/FN_Update_BoiDuongTapHuan.sql)

### Mô tả
Update danh sách khóa bồi dưỡng tập huấn tham gia của cán bộ/ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |
| 2 | `p_CanBoID` | INT | Có | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | `p_TenKhoaBoiDuong` | VARCHAR(500) | Có | | Tên khóa bồi dưỡng tập huấn |
| 4 | `p_MaLoaiBoiDuong` | VARCHAR(10) | Có | [`DM_LoaiBoiDuong(Ma)`](../../danh_muc/tables/DM_LoaiBoiDuong.sql) | Mã loại bồi dưỡng |
| 5 | `p_DonViToChuc` | VARCHAR(500) | Không | | Đơn vị tổ chức |
| 6 | `p_DiaDiemToChuc` | VARCHAR(500) | Không | | Địa điểm tổ chức |
| 7 | `p_ThoiGianBatDau` | DATE | Không | | Thời gian bắt đầu |
| 8 | `p_ThoiGianKetThuc` | DATE | Không | | Thời gian kết thúc |
| 9 | `p_MaNguonKinhPhi` | INT | Không | [`DM_NguonKinhPhi(Ma)`](../../danh_muc/tables/DM_NguonKinhPhi.sql) | Mã nguồn kinh phí |
| 10 | `p_ChungChi` | VARCHAR(500) | Không | | Chứng chỉ |
| 11 | `p_NgayCap` | DATE | Không | | Ngày cấp |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## XIV. [FN_Update_HuongDanHocVien](../functions/update/FN_Update_HuongDanHocVien.sql)

### Mô tả
Update danh sách cán bộ/ giảng viên hướng dẫn thành công SV/HV/NCS.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |
| 2 | `p_CanBoID` | INT | Có | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | `p_CCCDNguoiHoc` | VARCHAR(20) | Có | | Số CCCD/ Hộ chiếu của Người học |
| 4 | `p_TrachNhiemHuongDan` | VARCHAR(500) | Có | | Trách nhiệm hướng dẫn |
| 5 | `p_ThoiGianBatDau` | DATE | Có | | Thời gian bắt đầu |
| 6 | `p_ThoiGianKetThuc` | DATE | Có | | Thời gian kết thúc |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## XV. [FN_Update_KhenThuongCanBo](../functions/update/FN_Update_KhenThuongCanBo.sql)

### Mô tả
Update danh hiệu thi đua, giải thưởng, khen thưởng cán bộ/ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |
| 2 | `p_CanBoID` | INT | Có | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | `p_MaLoaiThiDuaGiaiThuong` | INT | Có | [`DM_LoaiThiDuaGiaiThuong(Ma)`](../../danh_muc/tables/DM_LoaiThiDuaGiaiThuong.sql) | Mã loại danh hiệu thi đua, giải thưởng, khen thưởng |
| 4 | `p_MaThiDuaGiaiThuong` | INT | Có | [`DM_ThiDuaGiaiThuongKhenThuong(ID)`](../../danh_muc/tables/DM_ThiDuaGiaiThuongKhenThuong.sql) | Mã danh hiệu thi đua, giải thưởng, khen thưởng |
| 5 | `p_SoQDKhenThuong` | VARCHAR(100) | Có | | Số quyết định |
| 6 | `p_MaPhuongThucKhenThuong` | INT | Có | [`DM_PhuongThucKhenThuong(Ma)`](../../danh_muc/tables/DM_PhuongThucKhenThuong.sql) | Mã phương thức khen thưởng |
| 7 | `p_NamKhenThuong` | INT | Có | | Năm khen thưởng |
| 8 | `p_MaCapKhenThuong` | INT | Có | [`DM_CapKhenThuong(Ma)`](../../danh_muc/tables/DM_CapKhenThuong.sql) | Mã cấp khen thưởng |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## XVI. [FN_Update_KyLuatCanBo](../functions/update/FN_Update_KyLuatCanBo.sql)

### Mô tả
Update danh sách kỷ luật cán bộ/ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |
| 2 | `p_CanBoID` | INT | Có | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | `p_MaLoaiKyLuat` | INT | Có | [`DM_LoaiKyLuatCanBo(Ma)`](../../danh_muc/tables/DM_LoaiKyLuatCanBo.sql) | Mã loại kỷ luật |
| 4 | `p_MaCapQuyetDinh` | INT | Có | [`DM_CapKhenThuong(Ma)`](../../danh_muc/tables/DM_CapKhenThuong.sql) | Mã cấp quyết định |
| 5 | `p_NgayQuyetDinh` | DATE | Có | | Ngày tháng năm quyết định |
| 6 | `p_SoQuyetDinh` | VARCHAR(100) | Có | | Số quyết định |
| 7 | `p_NamBiKyLuat` | INT | Có | | Năm bị kỷ luật |
| 8 | `p_LyDo` | VARCHAR(1000) | Không | | Lý do |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## XVII. [FN_Update_DanhGiaXepLoai](../functions/update/FN_Update_DanhGiaXepLoai.sql)

### Mô tả
Update đánh giá xếp loại cán bộ, giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |
| 2 | `p_CanBoID` | INT | Có | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | `p_MaDanhGia` | VARCHAR(10) | Có | [`DM_DanhGiaCongChucVienChuc(Ma)`](../../danh_muc/tables/DM_DanhGiaCongChucVienChuc.sql) | Mã đánh giá |
| 4 | `p_NamDanhGia` | INT | Có | | Năm đánh giá |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## XVIII. [FN_Update_HopDongLaoDong](../functions/update/FN_Update_HopDongLaoDong.sql)

### Mô tả
Update danh sách hợp đồng.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |
| 2 | `p_CanBoID` | INT | Có | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | `p_SoHopDong` | VARCHAR(100) | Có | | Số hợp đồng |
| 4 | `p_MaLoaiHopDong` | VARCHAR(10) | Có | [`DM_LoaiHopDong(Ma)`](../../danh_muc/tables/DM_LoaiHopDong.sql) | Mã loại hợp đồng |
| 5 | `p_SoQuyetDinh` | VARCHAR(100) | Có | | Số quyết định |
| 6 | `p_NgayQuyetDinh` | DATE | Có | | Ngày quyết định |
| 7 | `p_HieuLucTuNgay` | DATE | Có | | Có giá trị từ ngày tháng năm |
| 8 | `p_MaTinhTrangHopDong` | INT | Có | [`DM_TinhTrangHopDong(Ma)`](../../danh_muc/tables/DM_TinhTrangHopDong.sql) | Mã tình trạng hợp đồng |
| 9 | `p_HieuLucDenNgay` | DATE | Không | | Có giá trị đến ngày tháng năm |
| 10 | `p_LamViecToanThoiGian` | BOOLEAN | Không | | Làm việc toàn thời gian |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## XIX. [FN_Update_HopDongThinhGiang](../functions/update/FN_Update_HopDongThinhGiang.sql)

### Mô tả
Update danh sách hợp đồng thỉnh giảng.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |
| 2 | `p_CanBoID` | INT | Có | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | `p_MaHopDongThinhGiang` | VARCHAR(100) | Có | | Mã hợp đồng thỉnh giảng |
| 4 | `p_HieuLucTuNgay` | DATE | Có | | Có giá trị từ ngày tháng năm |
| 5 | `p_MaTinhTrangHopDong` | INT | Có | [`DM_TinhTrangHopDong(Ma)`](../../danh_muc/tables/DM_TinhTrangHopDong.sql) | Mã tình trạng hợp đồng |
| 6 | `p_SoSoLaoDong` | VARCHAR(100) | Không | | Số sổ lao động |
| 7 | `p_NgayCapSoLaoDong` | DATE | Không | | Ngày cấp sổ lao động |
| 8 | `p_NoiCapSoLaoDong` | VARCHAR(500) | Không | | Nơi cấp sổ lao động |
| 9 | `p_HieuLucDenNgay` | DATE | Không | | Có giá trị đến ngày tháng năm |
| 10 | `p_TyLeThoiGianGiangDay` | DECIMAL(5,2) | Không | | Tỷ lệ % thời gian giảng dạy |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## XX. [FN_Update_DoiTuongChinhSachCanBo](../functions/update/FN_Update_DoiTuongChinhSachCanBo.sql)

### Mô tả
Update đối tượng chính sách.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |
| 2 | `p_CanBoID` | INT | Có | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | `p_MaDoiTuongChinhSach` | INT | Có | [`DM_DoiTuongChinhSach(Ma)`](../../danh_muc/tables/DM_DoiTuongChinhSach.sql) | Mã đối tượng chính sách |
| 4 | `p_TuNgay` | DATE | Có | | Từ ngày tháng năm |
| 5 | `p_DenNgay` | DATE | Không | | Đến ngày tháng năm |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## XXI. [FN_Update_ChucDanhKhoaHocCanBo](../functions/update/FN_Update_ChucDanhKhoaHocCanBo.sql)

### Mô tả
Update chức danh khoa học của cán bộ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |
| 2 | `p_CanBoID` | INT | Có | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | `p_MaChucDanhKhoaHoc` | INT | Có | [`DM_ChucDanhKhoaHoc(Ma)`](../../danh_muc/tables/DM_ChucDanhKhoaHoc.sql) | Mã chức danh khoa học |
| 4 | `p_MaThamQuyenQuyetDinh` | INT | Có | [`DM_LoaiQuyetDinh(Ma)`](../../danh_muc/tables/DM_LoaiQuyetDinh.sql) | Mã thẩm quyền quyết định |
| 5 | `p_SoQuyetDinh` | VARCHAR(100) | Có | | Số quyết định |
| 6 | `p_NgayQuyetDinh` | DATE | Không | | Ngày tháng năm quyết định |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---

## XXII. [FN_Update_NganhDungTenGiangDay](../functions/update/FN_Update_NganhDungTenGiangDay.sql)

### Mô tả
Update ngành đứng tên giảng dạy.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_ID` | INT | Có | | ID bản ghi |
| 2 | `p_CanBoID` | INT | Có | [`CanBo(ID)`](../tables/CanBo.sql) | ID cán bộ |
| 3 | `p_MaNganhDaoTao` | VARCHAR(20) | Có | [`DM_NganhDaoTao(Ma)`](../../danh_muc/tables/DM_NganhDaoTao.sql) | Mã ngành đào tạo |
| 4 | `p_TrongSo` | DECIMAL(5,2) | Có | | Trọng số |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `SUCCESS` hoặc `ERROR\|...` |

---
*Cập nhật lần cuối: 17/01/2026*
