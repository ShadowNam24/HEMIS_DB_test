# Functions Import PostgreSQL - Module Cán bộ

Tài liệu chi tiết về các hàm Import dữ liệu cho module Cán bộ.

## Tổng quan

| # | Function | Sheet | Mô tả |
|---|----------|-------|-------|
| 1 | [FN_Import_CanBo](#i-fn_import_canbo) | TT | Danh sách đội ngũ |
| 2 | [FN_Import_DonViCongTac](#ii-fn_import_donvicongtac) | DVCT | Danh sách đơn vị công tác/ phòng ban của cán bộ/ giảng viên |
| 3 | [FN_Import_GiaoVienQPAN](#iii-fn_import_giaovienqpan) | QPAN | Giáo viên QPAN |
| 4 | [FN_Import_GiangVienNuocNgoai](#iv-fn_import_giangviennuocngoai) | GVNN | Giảng viên nước ngoài giảng dạy tại Việt Nam |
| 5 | [FN_Import_LinhVucNghienCuuCanBo](#v-fn_import_linhvucnghiencuucanbo) | NCCS | Lĩnh vực nghiên cứu của cán bộ/ giảng viên |
| 6 | [FN_Import_QuaTrinhCongTac](#vi-fn_import_quatrinhcongtac) | QTCT | Quá trình công tác của cán bộ/ giảng viên |
| 7 | [FN_Import_NganhGiangDay](#vii-fn_import_nganhgiangday) | NGD | Danh sách ngành giảng dạy của cán bộ/ giảng viên |
| 8 | [FN_Import_TrinhDoTiengDanToc](#viii-fn_import_trinhdotiengdantoc) | TDT | Trình độ tiếng dân tộc |
| 9 | [FN_Import_DonViThinhGiang](#ix-fn_import_donvithinhgiang) | DVTG | Danh sách đơn vị thỉnh giảng của cán bộ/ giảng viên |
| 10 | [FN_Import_PhuCap](#x-fn_import_phucap) | PC | Phụ cấp |
| 11 | [FN_Import_DienBienLuong](#xi-fn_import_dienbienluong) | DBL | Diễn biến lương |
| 12 | [FN_Import_QuaTrinhDaoTao](#xii-fn_import_quatrinhdaotao) | QTDT | Danh sách quá trình đào tạo của cán bộ/ giảng viên |
| 13 | [FN_Import_BoiDuongTapHuan](#xiii-fn_import_boiduongtaphuan) | BDTH | Danh sách khóa bồi dưỡng tập huấn tham gia của cán bộ/ giảng viên |
| 14 | [FN_Import_HuongDanHocVien](#xiv-fn_import_huongdanhocvien) | HDHV | Danh sách cán bộ/ giảng viên hướng dẫn thành công SV/HV/NCS |
| 15 | [FN_Import_KhenThuongCanBo](#xv-fn_import_khenthuongcanbo) | KT | Danh hiệu thi đua, giải thưởng, khen thưởng cán bộ/ giảng viên |
| 16 | [FN_Import_KyLuatCanBo](#xvi-fn_import_kyluatcanbo) | KL | Danh sách kỷ luật cán bộ/ giảng viên |
| 17 | [FN_Import_DanhGiaXepLoai](#xvii-fn_import_danhgiaxeploai) | DGXL | Đánh giá xếp loại cán bộ, giảng viên |
| 18 | [FN_Import_HopDongLaoDong](#xviii-fn_import_hopdonglaodong) | HDLD | Danh sách hợp đồng |
| 19 | [FN_Import_HopDongThinhGiang](#xix-fn_import_hopdongthinhgiang) | HDTG | Danh sách hợp đồng thỉnh giảng |
| 20 | [FN_Import_DoiTuongChinhSachCanBo](#xx-fn_import_doituongchinhsachcanbo) | DTCS | Đối tượng chính sách |
| 21 | [FN_Import_ChucDanhKhoaHocCanBo](#xxi-fn_import_chucdanhkhoahoccanbo) | CDKH | Chức danh khoa học của cán bộ giảng viên |
| 22 | [FN_Import_NganhDungTenGiangDay](#xxii-fn_import_nganhdungtengiangday) | DTMN | Ngành đứng tên giảng dạy |

---

## I. [FN_Import_CanBo](../functions/import/FN_Import_CanBo.sql)

### Mô tả
Import danh sách đội ngũ. Kiểm tra trùng lặp theo CCCD. Nếu tồn tại sẽ Update, nếu chưa sẽ Insert. Validate các mã danh mục (Giới tính, Quốc tịch, Dân tộc...).

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_Ho` | VARCHAR(100) | Có | | Họ |
| 2 | `p_Ten` | VARCHAR(50) | Có | | Tên |
| 3 | `p_NgaySinh` | VARCHAR(10) | Có | | Ngày sinh |
| 4 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/ Hộ chiếu |
| 5 | `p_MaGioiTinh` | VARCHAR(2) | Có | [`DM_GioiTinh(Ma)`](../../danh_muc/tables/DM_GioiTinh.sql) | Mã giới tính |
| 6 | `p_MaQuocTich` | VARCHAR(10) | Có | [`DM_QuocTich(Ma)`](../../danh_muc/tables/DM_QuocTich.sql) | Mã quốc tịch |
| 7 | `p_MaDanToc` | INT | Có | [`DM_DanToc(Ma)`](../../danh_muc/tables/DM_DanToc.sql) | Mã dân tộc |
| 8 | `p_MaChucVu` | VARCHAR(10) | Có | [`DM_ChucVu(Ma)`](../../danh_muc/tables/DM_ChucVu.sql) | Mã chức vụ công tác |
| 9 | `p_MaChucDanhNgheNghiep` | INT | Có | [`DM_ChucDanhNgheNghiep(Ma)`](../../danh_muc/tables/DM_ChucDanhNgheNghiep.sql) | Mã chức danh nghề nghiệp |
| 10 | `p_MaTrinhDoDaoTao` | INT | Có | [`DM_TrinhDoDaoTao(Ma)`](../../danh_muc/tables/DM_TrinhDoDaoTao.sql) | Mã trình độ đào tạo (cao nhất) |
| 11 | `p_TenNganhVanBang` | VARCHAR(500) | Có | | Tên ngành, chuyên môn ghi trên văn bằng |
| 12 | `p_MaTrangThaiCanBo` | INT | Có | [`DM_TrangThaiCanBo(Ma)`](../../danh_muc/tables/DM_TrangThaiCanBo.sql) | Mã trạng thái làm việc |
| 13 | `p_NgayTuyenDung` | VARCHAR(10) | Có | | Ngày tuyển dụng |
| 14 | `p_MaCanBo` | VARCHAR(50) | Không | | Mã cán bộ |
| 15 | `p_Email` | VARCHAR(100) | Không | | Email |
| 16 | `p_DienThoai` | VARCHAR(20) | Không | | Điện thoại |
| 17 | `p_SoSoBaoHiem` | VARCHAR(50) | Không | | Số sổ bảo hiểm xã hội |
| 18 | `p_MaTonGiao` | VARCHAR(2) | Không | [`DM_TonGiao(Ma)`](../../danh_muc/tables/DM_TonGiao.sql) | Mã tôn giáo |
| 19 | `p_MaTinhCuTru` | INT | Không | [`DM_TinhThanhPho(ID)`](../../danh_muc/tables/DM_TinhThanhPho.sql) | Mã tỉnh/ thành phố nơi cư trú |
| 20 | `p_MaXaPhuongCuTru` | INT | Không | [`DM_XaPhuong(ID)`](../../danh_muc/tables/DM_XaPhuong.sql) | Mã xã/ phường nơi cư trú |
| 21 | `p_MaChucDanhKhoaHoc` | INT | Không | [`DM_ChucDanhKhoaHoc(Ma)`](../../danh_muc/tables/DM_ChucDanhKhoaHoc.sql) | Mã chức danh khoa học |
| 22 | `p_MaChucDanhGiangVien` | INT | Không | [`DM_ChucDanhGiangVien(Ma)`](../../danh_muc/tables/DM_ChucDanhGiangVien.sql) | Mã chức danh giảng viên |
| 23 | `p_MaChucDanhNghienCuuKH` | VARCHAR(10) | Không | [`DM_ChucDanhNghienCuuKhoaHoc(Ma)`](../../danh_muc/tables/DM_ChucDanhNghienCuuKhoaHoc.sql) | Mã chức danh nghiên cứu khoa học |
| 24 | `p_MaNgach` | VARCHAR(20) | Không | [`DM_Ngach(Ma)`](../../danh_muc/tables/DM_Ngach.sql) | Mã ngạch/hạng công chức, viên chức |
| 25 | `p_MaChuyenMonDaoTao` | VARCHAR(20) | Không | [`DM_NganhDaoTao(Ma)`](../../danh_muc/tables/DM_NganhDaoTao.sql) | Mã chuyên môn đào tạo |
| 26 | `p_BacSiChuyenKhoaI` | VARCHAR(10) | Không | | Bác sĩ/ Dược sĩ chuyên khoa I |
| 27 | `p_BacSiChuyenKhoaII` | VARCHAR(10) | Không | | Bác sĩ/ Dược sĩ chuyên khoa II |
| 28 | `p_MaNgoaiNgu` | VARCHAR(10) | Không | [`DM_NgoaiNgu(Ma)`](../../danh_muc/tables/DM_NgoaiNgu.sql) | Mã ngoại ngữ |
| 29 | `p_MaKhungNangLucNN` | INT | Không | [`DM_KhungNangLucNgoaiNgu(Ma)`](../../danh_muc/tables/DM_KhungNangLucNgoaiNgu.sql) | Mã khung năng lực ngoại ngữ |
| 30 | `p_MaTrinhDoLLCT` | VARCHAR(10) | Không | [`DM_TrinhDoLyLuanChinhTri(Ma)`](../../danh_muc/tables/DM_TrinhDoLyLuanChinhTri.sql) | Mã trình độ lý luận chính trị |
| 31 | `p_MaTrinhDoQLNN` | VARCHAR(10) | Không | [`DM_TrinhDoQuanLyNhaNuoc(Ma)`](../../danh_muc/tables/DM_TrinhDoQuanLyNhaNuoc.sql) | Mã trình độ quản lý nhà nước |
| 32 | `p_MaTrinhDoTinHoc` | VARCHAR(10) | Không | [`DM_TrinhDoTinHoc(Ma)`](../../danh_muc/tables/DM_TrinhDoTinHoc.sql) | Mã trình độ tin học |
| 33 | `p_ChungChiSuPhamGV` | VARCHAR(10) | Không | | Chứng chỉ sư phạm giảng viên |
| 34 | `p_NgayChuyenTrangThai` | VARCHAR(10) | Không | | Ngày chuyển trạng thái |
| 35 | `p_SoQDTrangThai` | VARCHAR(100) | Không | | Số quyết định(Nghỉ hưu/Nghỉ việc/Chuyển đến...) |
| 36 | `p_NgayQDTrangThai` | VARCHAR(10) | Không | | Ngày quyết định(Nghỉ hưu/Nghỉ việc/Chuyển đến...) |
| 37 | `p_HinhThucChuyenDen` | VARCHAR(200) | Không | | Hình thức chuyển đến |
| 38 | `p_NgayKetThucTamNghi` | VARCHAR(10) | Không | | Ngày kết thúc tạm nghỉ |
| 39 | `p_CoQuanCongTac` | VARCHAR(500) | Không | | Cơ quan công tác |
| 40 | `p_NgayVaoDang` | VARCHAR(10) | Không | | Ngày vào đảng |
| 41 | `p_NgayVaoDangChinhThuc` | VARCHAR(10) | Không | | Ngày vào đảng chính thức |
| 42 | `p_NgayNhapNgu` | VARCHAR(10) | Không | | Ngày nhập ngũ |
| 43 | `p_NgayXuatNgu` | VARCHAR(10) | Không | | Ngày xuất ngũ |
| 44 | `p_MaHangThuongBinh` | INT | Không | [`DM_HangThuongBinh(Ma)`](../../danh_muc/tables/DM_HangThuongBinh.sql) | Mã thương binh hạng |
| 45 | `p_MaHoGiaDinhChinhSach` | INT | Không | [`DM_HoGiaDinhChinhSach(Ma)`](../../danh_muc/tables/DM_HoGiaDinhChinhSach.sql) | Mã gia đình chính sách |
| 46 | `p_LaCongChuc` | VARCHAR(10) | Không | | Là công chức |
| 47 | `p_LaVienChuc` | VARCHAR(10) | Không | | Là viên chức |
| 48 | `p_CoDayMacLenin` | VARCHAR(10) | Không | | Có dạy môn Mac-Lenin |
| 49 | `p_CoDaySuPham` | VARCHAR(10) | Không | | Có dạy môn sư phạm |
| 50 | `p_SoGiayPhepLaoDong` | VARCHAR(100) | Không | | Số giấy phép lao động (GV người nước ngoài) |
| 51 | `p_GiayPhepTuNgay` | VARCHAR(10) | Không | | Từ ngày (GV người nước ngoài) |
| 52 | `p_GiayPhepDenNgay` | VARCHAR(10) | Không | | Đến ngày (GV người nước ngoài) |
| 53 | `p_NganhThamGiaDTTX` | VARCHAR(200) | Không | | Ngành tham gia đào tạo từ xa |
| 54 | `p_ThoiGianHoTroDTTX` | VARCHAR(50) | Không | | Thời gian tham gia, hỗ trợ chuyên trách về ĐTTX(ngày/tháng) |
| 55 | `p_ThoiGianThamGiaDTTXTuan` | VARCHAR(50) | Không | | Thời gian tham gia ĐTTX/ tuần(số giờ trung bình) |
| 56 | `p_DiaChiHoTroDTTX` | VARCHAR(500) | Không | | Địa chỉ quản lý, hỗ trợ ĐTTX |
| 57 | `p_ThamNienCongTac` | VARCHAR(50) | Không | | Thâm niên công tác (Giảng viên thỉnh giảng) |
| 58 | `p_TenDoanhNghiepThinhGiang` | VARCHAR(500) | Không | | Tên doanh nghiệp (Giảng viên thỉnh giảng) |
| 59 | `p_KinhNghiemGiangDay` | VARCHAR(500) | Không | | Kinh nghiệm giảng dạy |
| 60 | `p_DapUngThongTu03` | VARCHAR(10) | Không | | Giảng viên đáp ứng điều 5 mục 5 thông tư số 03/2022/TT-BGDĐT |
| 61 | `p_CoChoLamViecRieng` | VARCHAR(10) | Không | | Có chỗ làm việc riêng(>= 6m2) |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `CanBo` |

---

## II. [FN_Import_DonViCongTac](../functions/import/FN_Import_DonViCongTac.sql)

### Mô tả
Import danh sách đơn vị công tác/ phòng ban của cán bộ/ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HoVaTen` | VARCHAR(200) | Có | | Họ và tên |
| 2 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/ Hộ chiếu |
| 3 | `p_MaPhongBan` | VARCHAR(50) | Có | | Mã phòng ban, đơn vị |
| 4 | `p_MaChucVu` | VARCHAR(10) | Có | [`DM_ChucVu(Ma)`](../../danh_muc/tables/DM_ChucVu.sql) | Mã chức vụ công tác |
| 5 | `p_MaHinhThucBoNhiem` | INT | Không | [`DM_HinhThucBoNhiem(Ma)`](../../danh_muc/tables/DM_HinhThucBoNhiem.sql) | Mã hình thức bổ nhiệm |
| 6 | `p_SoQuyetDinh` | VARCHAR(100) | Không | | Số quyết định |
| 7 | `p_NgayQuyetDinh` | VARCHAR(10) | Không | | Ngày quyết định |
| 8 | `p_LaDonViChinh` | VARCHAR(10) | Không | | Là đơn vị chính |
| 9 | `p_LaDonViGiangDay` | VARCHAR(10) | Không | | Là đơn vị giảng dạy |
| 10 | `p_HieuLucTuNgay` | VARCHAR(10) | Không | | Hiệu lực từ ngày tháng năm |
| 11 | `p_HieuLucDenNgay` | VARCHAR(10) | Không | | Hiệu lực đến ngày tháng năm |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `DonViCongTac` |

---

## III. [FN_Import_GiaoVienQPAN](../functions/import/FN_Import_GiaoVienQPAN.sql)

### Mô tả
Import giáo viên QPAN.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HoVaTen` | VARCHAR(200) | Có | | Họ và tên |
| 2 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/ Hộ chiếu |
| 3 | `p_NamBatDauBietPhai` | INT | Có | | Năm bắt đầu biệt phái |
| 4 | `p_MaLoaiGVQuocPhong` | INT | Có | [`DM_LoaiGiangVienQuocPhong(Ma)`](../../danh_muc/tables/DM_LoaiGiangVienQuocPhong.sql) | Mã loại giảng viên GDQPAN |
| 5 | `p_SoNamBietPhai` | INT | Không | | Số năm biệt phái |
| 6 | `p_MaDaoTaoGDQPAN` | INT | Không | [`DM_DaoTaoGDQPAN(Ma)`](../../danh_muc/tables/DM_DaoTaoGDQPAN.sql) | Mã đào tạo GDQPAN |
| 7 | `p_MaQuanHam` | VARCHAR(10) | Không | [`DM_QuanHam(Ma)`](../../danh_muc/tables/DM_QuanHam.sql) | Mã quân hàm |
| 8 | `p_SoTruongCongTac` | VARCHAR(500) | Không | | Sở trường công tác |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `GiaoVienQPAN` |

---

## IV. [FN_Import_GiangVienNuocNgoai](../functions/import/FN_Import_GiangVienNuocNgoai.sql)

### Mô tả
Import giảng viên nước ngoài giảng dạy tại Việt Nam.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HoVaTen` | VARCHAR(200) | Có | | Họ và tên |
| 2 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/ Hộ chiếu |
| 3 | `p_MaNoiDungHoatDongTaiVN` | INT | Có | [`DM_NoiDungHoatDongTaiVN(Ma)`](../../danh_muc/tables/DM_NoiDungHoatDongTaiVN.sql) | Mã nội dung hoạt động tại Việt Nam |
| 4 | `p_CoQuanChuQuanNuocNgoai` | VARCHAR(500) | Không | | Cơ quan chủ quản nước ngoài |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `GiangVienNuocNgoai` |

---

## V. [FN_Import_LinhVucNghienCuuCanBo](../functions/import/FN_Import_LinhVucNghienCuuCanBo.sql)

### Mô tả
Import lĩnh vực nghiên cứu của cán bộ/ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HoVaTen` | VARCHAR(200) | Có | | Họ và tên |
| 2 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/ Hộ chiếu |
| 3 | `p_MaLinhVucNghienCuu` | INT | Có | [`DM_LinhVucNghienCuu(Ma)`](../../danh_muc/tables/DM_LinhVucNghienCuu.sql) | Mã lĩnh vực nghiên cứu |
| 4 | `p_LaLinhVucChuyenSau` | VARCHAR(10) | Không | | Là lĩnh vực nghiên cứu chuyên sâu |
| 5 | `p_SoNamNghienCuu` | INT | Không | | Số năm nghiên cứu |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `LinhVucNghienCuuCanBo` |

---

## VI. [FN_Import_QuaTrinhCongTac](../functions/import/FN_Import_QuaTrinhCongTac.sql)

### Mô tả
Import quá trình công tác của cán bộ/ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HoVaTen` | VARCHAR(200) | Có | | Họ và tên |
| 2 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/ Hộ chiếu |
| 3 | `p_TuThangNam` | VARCHAR(10) | Có | | Từ tháng năm |
| 4 | `p_DenThangNam` | VARCHAR(10) | Có | | Đến tháng năm |
| 5 | `p_MaChucVu` | VARCHAR(10) | Có | [`DM_ChucVu(Ma)`](../../danh_muc/tables/DM_ChucVu.sql) | Mã chức vụ công tác |
| 6 | `p_MaChucDanhGiangVien` | INT | Không | [`DM_ChucDanhGiangVien(Ma)`](../../danh_muc/tables/DM_ChucDanhGiangVien.sql) | Mã chức danh giảng viên |
| 7 | `p_DonViCongTac` | VARCHAR(500) | Không | | Đơn vị công tác |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `QuaTrinhCongTac` |

---

## VII. [FN_Import_NganhGiangDay](../functions/import/FN_Import_NganhGiangDay.sql)

### Mô tả
Import danh sách ngành giảng dạy của cán bộ/ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HoVaTen` | VARCHAR(200) | Có | | Họ và tên |
| 2 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/ Hộ chiếu |
| 3 | `p_MaTrinhDoGiangDay` | INT | Có | [`DM_TrinhDoDaoTao(Ma)`](../../danh_muc/tables/DM_TrinhDoDaoTao.sql) | Mã trình độ giảng dạy |
| 4 | `p_MaNganhGiangDay` | VARCHAR(20) | Có | [`DM_NganhDaoTao(Ma)`](../../danh_muc/tables/DM_NganhDaoTao.sql) | Mã ngành giảng dạy |
| 5 | `p_LaNganhChinh` | VARCHAR(10) | Không | | Là ngành chính |
| 6 | `p_DonViThinhGiang` | VARCHAR(500) | Không | | Đơn vị thỉnh giảng |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `NganhGiangDay` |

---

## VIII. [FN_Import_TrinhDoTiengDanToc](../functions/import/FN_Import_TrinhDoTiengDanToc.sql)

### Mô tả
Import trình độ tiếng dân tộc.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HoVaTen` | VARCHAR(200) | Có | | Họ và tên |
| 2 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/ Hộ chiếu |
| 3 | `p_MaTiengDanToc` | INT | Có | [`DM_TiengDanToc(Ma)`](../../danh_muc/tables/DM_TiengDanToc.sql) | Mã tiếng dân tộc |
| 4 | `p_MaKhungTrinhDo` | INT | Không | [`DM_KhungNangLucNgoaiNgu(Ma)`](../../danh_muc/tables/DM_KhungNangLucNgoaiNgu.sql) | Mã khung trình độ |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `TrinhDoTiengDanToc` |

---

## IX. [FN_Import_DonViThinhGiang](../functions/import/FN_Import_DonViThinhGiang.sql)

### Mô tả
Import danh sách đơn vị thỉnh giảng của cán bộ/ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HoVaTen` | VARCHAR(200) | Có | | Họ và tên |
| 2 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/ Hộ chiếu |
| 3 | `p_ThoiGianBatDau` | VARCHAR(10) | Có | | Thời gian bắt đầu |
| 4 | `p_ThoiGianKetThuc` | VARCHAR(10) | Có | | Thời gian kết thúc |
| 5 | `p_ThamNienGiangDay` | INT | Có | | Thâm niên giảng dạy (Số năm) |
| 6 | `p_TenDonViThinhGiang` | VARCHAR(500) | Không | | Đơn vị thỉnh giảng |
| 7 | `p_SoHopDongThinhGiang` | VARCHAR(100) | Không | | Số hợp đồng thỉnh giảng |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `DonViThinhGiang` |

---

## X. [FN_Import_PhuCap](../functions/import/FN_Import_PhuCap.sql)

### Mô tả
Import phụ cấp.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HoVaTen` | VARCHAR(200) | Có | | Họ và tên |
| 2 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/ Hộ chiếu |
| 3 | `p_MaBacLuong` | INT | Có | [`DM_BacLuong(Ma)`](../../danh_muc/tables/DM_BacLuong.sql) | Mã bậc lương |
| 4 | `p_NgayHuongLuong` | VARCHAR(10) | Có | | Ngày tháng năm hưởng lương |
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
| 1 | `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `PhuCap` |

---

## XI. [FN_Import_DienBienLuong](../functions/import/FN_Import_DienBienLuong.sql)

### Mô tả
Import diễn biến lương.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HoVaTen` | VARCHAR(200) | Có | | Họ và tên |
| 2 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/ Hộ chiếu |
| 3 | `p_MaTrinhDoDaoTao` | INT | Có | [`DM_TrinhDoDaoTao(Ma)`](../../danh_muc/tables/DM_TrinhDoDaoTao.sql) | Mã trình độ đào tạo |
| 4 | `p_NgayThangNam` | VARCHAR(10) | Không | | Ngày tháng năm |
| 5 | `p_MaBacLuong` | INT | Không | [`DM_BacLuong(Ma)`](../../danh_muc/tables/DM_BacLuong.sql) | Mã bậc lương |
| 6 | `p_MaHeSoLuong` | INT | Không | [`DM_HeSoLuong(Ma)`](../../danh_muc/tables/DM_HeSoLuong.sql) | Mã hệ số lương |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `DienBienLuong` |

---

## XII. [FN_Import_QuaTrinhDaoTao](../functions/import/FN_Import_QuaTrinhDaoTao.sql)

### Mô tả
Import danh sách quá trình đào tạo của cán bộ/ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HoVaTen` | VARCHAR(200) | Có | | Họ và tên |
| 2 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/ Hộ chiếu |
| 3 | `p_MaTrinhDoDaoTao` | INT | Có | [`DM_TrinhDoDaoTao(Ma)`](../../danh_muc/tables/DM_TrinhDoDaoTao.sql) | Mã trình độ đào tạo |
| 4 | `p_CoSoDaoTao` | VARCHAR(500) | Có | | Cơ sở đào tạo |
| 5 | `p_ThoiGianBatDau` | VARCHAR(10) | Có | | Thời gian bắt đầu |
| 6 | `p_MaQuocGiaDaoTao` | VARCHAR(10) | Không | [`DM_QuocTich(Ma)`](../../danh_muc/tables/DM_QuocTich.sql) | Mã quốc gia đào tạo |
| 7 | `p_ThoiGianKetThuc` | VARCHAR(10) | Không | | Thời gian kết thúc |
| 8 | `p_MaNganhDaoTao` | VARCHAR(20) | Không | [`DM_NganhDaoTao(Ma)`](../../danh_muc/tables/DM_NganhDaoTao.sql) | Mã ngành đào tạo |
| 9 | `p_NamTotNghiep` | INT | Không | | Năm tốt nghiệp |
| 10 | `p_MaLoaiHinhDaoTao` | INT | Không | [`DM_LoaiHinhDaoTao(Ma)`](../../danh_muc/tables/DM_LoaiHinhDaoTao.sql) | Mã loại hình đào tạo |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `QuaTrinhDaoTao` |

---

## XIII. [FN_Import_BoiDuongTapHuan](../functions/import/FN_Import_BoiDuongTapHuan.sql)

### Mô tả
Import danh sách khóa bồi dưỡng tập huấn tham gia của cán bộ/ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HoVaTen` | VARCHAR(200) | Có | | Họ và tên |
| 2 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/ Hộ chiếu |
| 3 | `p_TenKhoaBoiDuong` | VARCHAR(500) | Có | | Tên khóa bồi dưỡng tập huấn |
| 4 | `p_MaLoaiBoiDuong` | VARCHAR(10) | Có | [`DM_LoaiBoiDuong(Ma)`](../../danh_muc/tables/DM_LoaiBoiDuong.sql) | Mã loại bồi dưỡng |
| 5 | `p_DonViToChuc` | VARCHAR(500) | Không | | Đơn vị tổ chức |
| 6 | `p_DiaDiemToChuc` | VARCHAR(500) | Không | | Địa điểm tổ chức |
| 7 | `p_ThoiGianBatDau` | VARCHAR(10) | Không | | Thời gian bắt đầu |
| 8 | `p_ThoiGianKetThuc` | VARCHAR(10) | Không | | Thời gian kết thúc |
| 9 | `p_MaNguonKinhPhi` | INT | Không | [`DM_NguonKinhPhi(Ma)`](../../danh_muc/tables/DM_NguonKinhPhi.sql) | Mã nguồn kinh phí |
| 10 | `p_ChungChi` | VARCHAR(500) | Không | | Chứng chỉ |
| 11 | `p_NgayCap` | VARCHAR(10) | Không | | Ngày cấp |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `BoiDuongTapHuan` |

---

## XIV. [FN_Import_HuongDanHocVien](../functions/import/FN_Import_HuongDanHocVien.sql)

### Mô tả
Import danh sách cán bộ/ giảng viên hướng dẫn thành công SV/HV/NCS.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HoVaTen` | VARCHAR(200) | Có | | Họ và tên |
| 2 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/ Hộ chiếu |
| 3 | `p_CCCDNguoiHoc` | VARCHAR(20) | Có | | Số CCCD/ Hộ chiếu của Người học |
| 4 | `p_TrachNhiemHuongDan` | VARCHAR(500) | Có | | Trách nhiệm hướng dẫn |
| 5 | `p_ThoiGianBatDau` | VARCHAR(10) | Có | | Thời gian bắt đầu |
| 6 | `p_ThoiGianKetThuc` | VARCHAR(10) | Có | | Thời gian kết thúc |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `HuongDanHocVien` |

---

## XV. [FN_Import_KhenThuongCanBo](../functions/import/FN_Import_KhenThuongCanBo.sql)

### Mô tả
Import danh hiệu thi đua, giải thưởng, khen thưởng cán bộ/ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HoVaTen` | VARCHAR(200) | Có | | Họ và tên |
| 2 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/ Hộ chiếu |
| 3 | `p_MaLoaiThiDuaGiaiThuong` | INT | Có | [`DM_LoaiThiDuaGiaiThuong(Ma)`](../../danh_muc/tables/DM_LoaiThiDuaGiaiThuong.sql) | Mã loại danh hiệu thi đua, giải thưởng, khen thưởng |
| 4 | `p_MaThiDuaGiaiThuong` | INT | Có | [`DM_ThiDuaGiaiThuongKhenThuong(ID)`](../../danh_muc/tables/DM_ThiDuaGiaiThuongKhenThuong.sql) | Mã danh hiệu thi đua, giải thưởng, khen thưởng |
| 5 | `p_SoQDKhenThuong` | VARCHAR(100) | Có | | Số quyết định |
| 6 | `p_MaPhuongThucKhenThuong` | INT | Có | [`DM_PhuongThucKhenThuong(Ma)`](../../danh_muc/tables/DM_PhuongThucKhenThuong.sql) | Mã phương thức khen thưởng |
| 7 | `p_NamKhenThuong` | INT | Có | | Năm khen thưởng |
| 8 | `p_MaCapKhenThuong` | INT | Có | [`DM_CapKhenThuong(Ma)`](../../danh_muc/tables/DM_CapKhenThuong.sql) | Mã cấp khen thưởng |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `KhenThuongCanBo` |

---

## XVI. [FN_Import_KyLuatCanBo](../functions/import/FN_Import_KyLuatCanBo.sql)

### Mô tả
Import danh sách kỷ luật cán bộ/ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HoVaTen` | VARCHAR(200) | Có | | Họ và tên |
| 2 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/ Hộ chiếu |
| 3 | `p_MaLoaiKyLuat` | INT | Có | [`DM_LoaiKyLuatCanBo(Ma)`](../../danh_muc/tables/DM_LoaiKyLuatCanBo.sql) | Mã loại kỷ luật |
| 4 | `p_MaCapQuyetDinh` | INT | Có | [`DM_CapKhenThuong(Ma)`](../../danh_muc/tables/DM_CapKhenThuong.sql) | Mã cấp quyết định |
| 5 | `p_NgayQuyetDinh` | VARCHAR(10) | Có | | Ngày tháng năm quyết định |
| 6 | `p_SoQuyetDinh` | VARCHAR(100) | Có | | Số quyết định |
| 7 | `p_NamBiKyLuat` | INT | Có | | Năm bị kỷ luật |
| 8 | `p_LyDo` | VARCHAR(1000) | Không | | Lý do |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `KyLuatCanBo` |

---

## XVII. [FN_Import_DanhGiaXepLoai](../functions/import/FN_Import_DanhGiaXepLoai.sql)

### Mô tả
Import đánh giá xếp loại cán bộ, giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HoVaTen` | VARCHAR(200) | Có | | Họ và tên |
| 2 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/ Hộ chiếu |
| 3 | `p_MaDanhGia` | VARCHAR(10) | Có | [`DM_DanhGiaCongChucVienChuc(Ma)`](../../danh_muc/tables/DM_DanhGiaCongChucVienChuc.sql) | Mã đánh giá |
| 4 | `p_NamDanhGia` | INT | Có | | Năm đánh giá |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `DanhGiaXepLoai` |

---

## XVIII. [FN_Import_HopDongLaoDong](../functions/import/FN_Import_HopDongLaoDong.sql)

### Mô tả
Import danh sách hợp đồng.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HoVaTen` | VARCHAR(200) | Có | | Họ và tên |
| 2 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/ Hộ chiếu |
| 3 | `p_SoHopDong` | VARCHAR(100) | Có | | Số hợp đồng |
| 4 | `p_MaLoaiHopDong` | VARCHAR(10) | Có | [`DM_LoaiHopDong(Ma)`](../../danh_muc/tables/DM_LoaiHopDong.sql) | Mã loại hợp đồng |
| 5 | `p_SoQuyetDinh` | VARCHAR(100) | Có | | Số quyết định |
| 6 | `p_NgayQuyetDinh` | VARCHAR(10) | Có | | Ngày quyết định |
| 7 | `p_HieuLucTuNgay` | VARCHAR(10) | Có | | Có giá trị từ ngày tháng năm |
| 8 | `p_MaTinhTrangHopDong` | INT | Có | [`DM_TinhTrangHopDong(Ma)`](../../danh_muc/tables/DM_TinhTrangHopDong.sql) | Mã tình trạng hợp đồng |
| 9 | `p_HieuLucDenNgay` | VARCHAR(10) | Không | | Có giá trị đến ngày tháng năm |
| 10 | `p_LamViecToanThoiGian` | VARCHAR(10) | Không | | Làm việc toàn thời gian |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `HopDongLaoDong` |

---

## XIX. [FN_Import_HopDongThinhGiang](../functions/import/FN_Import_HopDongThinhGiang.sql)

### Mô tả
Import danh sách hợp đồng thỉnh giảng.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HoVaTen` | VARCHAR(200) | Có | | Họ và tên |
| 2 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/ Hộ chiếu |
| 3 | `p_MaHopDongThinhGiang` | VARCHAR(100) | Có | | Mã hợp đồng thỉnh giảng |
| 4 | `p_HieuLucTuNgay` | VARCHAR(10) | Có | | Có giá trị từ ngày tháng năm |
| 5 | `p_MaTinhTrangHopDong` | INT | Có | [`DM_TinhTrangHopDong(Ma)`](../../danh_muc/tables/DM_TinhTrangHopDong.sql) | Mã tình trạng hợp đồng |
| 6 | `p_SoSoLaoDong` | VARCHAR(100) | Không | | Số sổ lao động |
| 7 | `p_NgayCapSoLaoDong` | VARCHAR(10) | Không | | Ngày cấp sổ lao động |
| 8 | `p_NoiCapSoLaoDong` | VARCHAR(500) | Không | | Nơi cấp sổ lao động |
| 9 | `p_HieuLucDenNgay` | VARCHAR(10) | Không | | Có giá trị đến ngày tháng năm |
| 10 | `p_TyLeThoiGianGiangDay` | DECIMAL(5,2) | Không | | Tỷ lệ % thời gian giảng dạy |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `HopDongThinhGiang` |

---

## XX. [FN_Import_DoiTuongChinhSachCanBo](../functions/import/FN_Import_DoiTuongChinhSachCanBo.sql)

### Mô tả
Import đối tượng chính sách.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HoVaTen` | VARCHAR(200) | Có | | Họ và tên |
| 2 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/ Hộ chiếu |
| 3 | `p_MaDoiTuongChinhSach` | INT | Có | [`DM_DoiTuongChinhSach(Ma)`](../../danh_muc/tables/DM_DoiTuongChinhSach.sql) | Mã đối tượng chính sách |
| 4 | `p_TuNgay` | VARCHAR(10) | Có | | Từ ngày tháng năm |
| 5 | `p_DenNgay` | VARCHAR(10) | Không | | Đến ngày tháng năm |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `DoiTuongChinhSachCanBo` |

---

## XXI. [FN_Import_ChucDanhKhoaHocCanBo](../functions/import/FN_Import_ChucDanhKhoaHocCanBo.sql)

### Mô tả
Import chức danh khoa học của cán bộ giảng viên.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HoVaTen` | VARCHAR(200) | Có | | Họ và tên |
| 2 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/ Hộ chiếu |
| 3 | `p_MaChucDanhKhoaHoc` | INT | Có | [`DM_ChucDanhKhoaHoc(Ma)`](../../danh_muc/tables/DM_ChucDanhKhoaHoc.sql) | Mã chức danh khoa học |
| 4 | `p_MaThamQuyenQuyetDinh` | INT | Có | [`DM_LoaiQuyetDinh(Ma)`](../../danh_muc/tables/DM_LoaiQuyetDinh.sql) | Mã thẩm quyền quyết định |
| 5 | `p_SoQuyetDinh` | VARCHAR(100) | Có | | Số quyết định |
| 6 | `p_NgayQuyetDinh` | VARCHAR(10) | Không | | Ngày tháng năm quyết định |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `ChucDanhKhoaHocCanBo` |

---

## XXII. [FN_Import_NganhDungTenGiangDay](../functions/import/FN_Import_NganhDungTenGiangDay.sql)

### Mô tả
Import ngành đứng tên giảng dạy.

### Tham số
| # | Tham số | Kiểu | Bắt buộc | Tham chiếu | Mô tả |
|---|---------|------|----------|------------|-------|
| 1 | `p_HoVaTen` | VARCHAR(200) | Có | | Họ và tên |
| 2 | `p_SoCCCD` | VARCHAR(20) | Có | | Số CCCD/ Hộ chiếu |
| 3 | `p_MaNganhDaoTao` | VARCHAR(20) | Có | [`DM_NganhDaoTao(Ma)`](../../danh_muc/tables/DM_NganhDaoTao.sql) | Mã ngành đào tạo |
| 4 | `p_TrongSo` | DECIMAL(5,2) | Có | | Trọng số |

### Kết quả trả về
| # | Cột | Kiểu | Mô tả |
|---|-----|------|-------|
| 1 | `Result` | VARCHAR | `INSERTED`, `UPDATED` hoặc `ERROR\|...` |
| 2 | `ID` | INT | ID bản ghi `NganhDungTenGiangDay` |

---
*Cập nhật lần cuối: 17/01/2026*
