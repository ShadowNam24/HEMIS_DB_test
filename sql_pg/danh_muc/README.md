# HEMIS Data Warehouse - Danh mục dùng chung

Các bảng danh mục (DM_*) dùng chung cho tất cả các module trong hệ thống HEMIS.

## Thống kê

| Loại | Số lượng |
| --- | --- |
| Bảng danh mục | 154 |
| **Tổng** | **154 tables** |

## Chạy script

```powershell
# Windows PowerShell
$env:PGPASSWORD='your_password'; $env:PGCLIENTENCODING='UTF8'
psql -h localhost -U postgres -d warehouse -f sql_pg/danh_muc/init_danh_muc.sql
```

```bash
# Linux/macOS
PGPASSWORD='your_password' psql -h localhost -U postgres -d warehouse -f sql_pg/danh_muc/init_danh_muc.sql
```

## Cấu trúc thư mục

```
danh_muc/
├── tables/              # 154 file DM_*.sql
├── init_danh_muc.sql    # Script khởi tạo
└── README.md
```

### Danh sách bảng (154)

| STT | Bảng | Mô tả (Tham khảo) |
| --- | --- | --- |
| 1 | DM_BacLuong | Lưu trữ danh mục bậc lương |
| 2 | DM_CapHoiNghi | Lưu trữ danh mục cấp hội nghị |
| 3 | DM_CapKhenThuong | Lưu trữ các cấp khen thưởng |
| 4 | DM_ChuSoHuu | Lưu trữ danh mục chủ sở hữu tài sản |
| 5 | DM_ChucDanhGiangVien | Lưu trữ danh mục chức danh giảng viên |
| 6 | DM_ChucDanhHoiDong | Lưu trữ danh mục chức danh hội đồng |
| 7 | DM_ChucDanhKhoaHoc | Lưu trữ danh mục chức danh khoa học |
| 8 | DM_ChucDanhNgheNghiep | Lưu trữ danh mục chức danh nghề nghiệp cán bộ |
| 9 | DM_ChucDanhNghienCuuKhoaHoc | Lưu trữ danh mục chức danh nghiên cứu khoa học |
| 10 | DM_ChucDanhPhongBan | Lưu trữ danh mục chức danh phòng ban |
| 11 | DM_ChucVu | Lưu trữ danh mục chức vụ cán bộ |
| 12 | DM_ChucVuCoQuanCongTac | Lưu trữ danh mục chức vụ cơ quan công tác |
| 13 | DM_ChuongTrinhDaoTao | Lưu trữ danh mục chương trình đào tạo |
| 14 | DM_CoQuanBanHanh | Lưu trữ danh mục cơ quan ban hành văn bản |
| 15 | DM_CoQuanChuQuan | Lưu trữ danh mục cơ quan chủ quản |
| 16 | DM_CoSoChuQuan | Lưu trữ danh mục các cơ quan chủ quản |
| 17 | DM_DanToc | Lưu trữ danh mục 55 dân tộc Việt Nam |
| 18 | DM_DanhGiaCongChucVienChuc | Lưu trữ danh mục đánh giá xếp loại công chức, viên chức |
| 19 | DM_DanhGiaKQNVKHCN | Lưu trữ danh mục đánh giá kết quả nhiệm vụ khoa học công nghệ |
| 20 | DM_DanhHieuVinhDuGiaiThuong | Lưu trữ danh mục danh hiệu vinh dự và giải thưởng |
| 21 | DM_DaoTaoGDQPAN | Lưu trữ danh mục đào tạo GDQPAN |
| 22 | DM_DoiTuongChinhSach | Lưu trữ danh mục đối tượng chính sách |
| 23 | DM_DoiTuongDauVao | Lưu trữ danh mục đối tượng tuyển sinh |
| 24 | DM_DoiTuongUuTien | Lưu trữ danh mục đối tượng ưu tiên tuyển sinh |
| 25 | DM_DonViCapBang | Lưu trữ danh mục đơn vị cấp bằng |
| 26 | DM_GioiTinh | Lưu trữ danh mục giới tính |
| 27 | DM_HangThuongBinh | Lưu trữ danh mục hạng thương binh |
| 28 | DM_HeSoLuong | Lưu trữ danh mục hệ số lương |
| 29 | DM_HinhThucBoNhiem | Lưu trữ danh mục hình thức bổ nhiệm |
| 30 | DM_HinhThucChuyenGiaoCongNghe | Lưu trữ danh mục hình thức chuyển giao công nghệ |
| 31 | DM_HinhThucDaoTao | Lưu trữ danh mục hình thức đào tạo |
| 32 | DM_HinhThucDaoTaoTheoHTTS | Lưu trữ danh mục hình thức đào tạo theo hệ thống tuyển sinh |
| 33 | DM_HinhThucDoanhNghiepKHCN | Lưu trữ danh mục hình thức doanh nghiệp KHCN |
| 34 | DM_HinhThucSoHuu | Lưu trữ danh mục hình thức sở hữu |
| 35 | DM_HinhThucSuDung | Lưu trữ danh mục hình thức sử dụng |
| 36 | DM_HinhThucThamGiaGVDuocCuDiDaoTao | Lưu trữ danh mục hình thức tham gia của giáo viên được cử đi đào tạo |
| 37 | DM_HinhThucThanhLap | Lưu trữ danh mục hình thức thành lập cơ sở |
| 38 | DM_HinhThucTuyenDung | Lưu trữ các hình thức tuyển dụng |
| 39 | DM_HinhThucTuyenSinh | Lưu trữ danh mục hình thức tuyển sinh |
| 40 | DM_HoGiaDinhChinhSach | Lưu trữ danh mục loại hộ gia đình chính sách |
| 41 | DM_HoatDongTaiChinh | Lưu trữ danh mục các hoạt động tài chính |
| 42 | DM_HocCheDaoTao | Lưu trữ danh mục học chế đào tạo |
| 43 | DM_HopTac | Lưu trữ danh mục hình thức hợp tác quốc tế |
| 44 | DM_KetQuaKiemDinh | Lưu trữ danh mục kết quả kiểm định |
| 45 | DM_KhoiNganh | Lưu trữ danh mục khối ngành |
| 46 | DM_KhuVuc | Lưu trữ danh mục khu vực |
| 47 | DM_KhuVucTuyenSinh | Lưu trữ danh mục khu vực tuyển sinh |
| 48 | DM_KhungNangLucNgoaiNgu | Lưu trữ danh mục khung năng lực ngoại ngữ 6 bậc |
| 49 | DM_LinhVucDaoTao | Lưu trữ danh mục lĩnh vực đào tạo |
| 50 | DM_LinhVucNghienCuu | Lưu trữ danh mục lĩnh vực nghiên cứu |
| 51 | DM_LinhVucNghienCuu_CSGD | Lưu trữ danh mục lĩnh vực nghiên cứu chi tiết cho CSGD |
| 52 | DM_LoaiBoiDuong | Lưu trữ danh mục loại bồi dưỡng |
| 53 | DM_LoaiChuongTrinhDaoTao | Lưu trữ danh mục loại chương trình đào tạo |
| 54 | DM_LoaiChuongTrinhLienKetDaoTao | Lưu trữ danh mục loại chương trình liên kết đào tạo |
| 55 | DM_LoaiCongTrinhCSVC | Lưu trữ danh mục loại công trình cơ sở vật chất |
| 56 | DM_LoaiDeAnChuongTrinh | Lưu trữ danh mục loại đề án chương trình |
| 57 | DM_LoaiDeTai | Lưu trữ danh mục loại đề tài nghiên cứu khoa học |
| 58 | DM_LoaiGiaiThuongKHCN | Lưu trữ danh mục loại giải thưởng khoa học công nghệ |
| 59 | DM_LoaiGiangVienQuocPhong | Lưu trữ danh mục loại giảng viên quốc phòng |
| 60 | DM_LoaiHinhCoSoDaoTao | Lưu trữ danh mục loại hình cơ sở đào tạo |
| 61 | DM_LoaiHinhDaoTao | Lưu trữ danh mục loại hình đào tạo |
| 62 | DM_LoaiHinhTruong | Lưu trữ danh mục loại hình trường |
| 63 | DM_LoaiHocBong | Lưu trữ các loại học bổng |
| 64 | DM_LoaiHocVien | Lưu trữ loại học viên |
| 65 | DM_LoaiHopDong | Lưu trữ danh mục loại hợp đồng |
| 66 | DM_LoaiKhuyetTat | Lưu trữ danh mục loại khuyết tật |
| 67 | DM_LoaiKyLuat | Lưu trữ các loại kỷ luật người học |
| 68 | DM_LoaiKyLuatCanBo | Lưu trữ danh mục loại kỷ luật cán bộ |
| 69 | DM_LoaiLienKet | Lưu trữ danh mục loại liên kết |
| 70 | DM_LoaiLuuHocSinh | Lưu trữ danh mục loại lưu học sinh |
| 71 | DM_LoaiNhiemVuBaoVeMoiTruong | Lưu trữ danh mục loại nhiệm vụ bảo vệ môi trường |
| 72 | DM_LoaiPhongBan | Lưu trữ danh mục loại phòng ban |
| 73 | DM_LoaiPhongHoc | Lưu trữ danh mục loại phòng học |
| 74 | DM_LoaiPhongThiNghiem | Lưu trữ danh mục loại phòng thí nghiệm |
| 75 | DM_LoaiQuyetDinh | Lưu trữ danh mục loại quyết định |
| 76 | DM_LoaiQuyetDinhCTDT | Lưu trữ danh mục loại quyết định chương trình đào tạo |
| 77 | DM_LoaiSachTapChi | Lưu trữ danh mục loại sách/tạp chí |
| 78 | DM_LoaiTaiSanTriTue | Lưu trữ danh mục loại tài sản trí tuệ |
| 79 | DM_LoaiThamGiaKHCN | Lưu trữ danh mục loại tham gia khoa học công nghệ |
| 80 | DM_LoaiThiDuaGiaiThuong | Lưu trữ các loại thi đua, giải thưởng, khen thưởng |
| 81 | DM_LoaiToChuc | Lưu trữ danh mục loại tổ chức cho module Hợp tác doanh nghiệp |
| 82 | DM_LoaiTotNghiep | Lưu trữ danh mục loại tốt nghiệp |
| 83 | DM_LoaiVanBan | Lưu trữ danh mục loại văn bản |
| 84 | DM_LoaiViPham | Lưu trữ các loại vi phạm của người học |
| 85 | DM_LuaChon | Lưu trữ các giá trị lựa chọn Có/Không |
| 86 | DM_MaDauMoiLienHe | Lưu trữ danh mục mã đầu mối liên hệ |
| 87 | DM_MucDichSuDungCSVC | Lưu trữ danh mục mục đích sử dụng cơ sở vật chất |
| 88 | DM_MucDichSuDungDat | Lưu trữ danh mục mục đích sử dụng đất |
| 89 | DM_MucGiaiThuongKHCN | Lưu trữ danh mục mức giải thưởng khoa học công nghệ |
| 90 | DM_MucTieuNhiemVuKHCN | Lưu trữ danh mục mục tiêu nhiệm vụ khoa học công nghệ |
| 91 | DM_Ngach | Lưu trữ danh mục ngạch công chức viên chức |
| 92 | DM_NganhDaoTao | Lưu trữ danh mục ngành đào tạo |
| 93 | DM_NganhKinhTe | Lưu trữ danh mục ngành kinh tế |
| 94 | DM_NgoaiNgu | Lưu trữ danh mục ngoại ngữ |
| 95 | DM_NguonKinhPhi | Lưu trữ danh mục nguồn kinh phí |
| 96 | DM_NguonKinhPhiDeAn | Lưu trữ danh mục nguồn kinh phí đề án |
| 97 | DM_NguonKinhPhiGiaoVienHTQT | Lưu trữ danh mục nguồn kinh phí giáo viên hợp tác quốc tế |
| 98 | DM_NguonKinhPhiHTQT | Lưu trữ danh mục nguồn kinh phí hợp tác quốc tế |
| 99 | DM_NguonKinhPhiKHCN | Lưu trữ danh mục nguồn kinh phí khoa học công nghệ |
| 100 | DM_NguonKinhPhiLuuHocSinh | Lưu trữ danh mục nguồn kinh phí lưu học sinh |
| 101 | DM_NhomNganh | Lưu trữ danh mục nhóm ngành đào tạo |
| 102 | DM_NoiDungHoatDongTaiVN | Lưu trữ danh mục nội dung hoạt động tại Việt Nam |
| 103 | DM_PhanCapNhiemVuKHCN | Lưu trữ danh mục phân cấp nhiệm vụ khoa học công nghệ |
| 104 | DM_PhanLoaiBaiBaoKhoaHoc | Lưu trữ danh mục phân loại bài báo khoa học |
| 105 | DM_PhanLoaiCSVC | Lưu trữ danh mục phân loại cơ sở vật chất |
| 106 | DM_PhanLoaiCoSo | Lưu trữ danh mục phân loại cơ sở giáo dục |
| 107 | DM_PhanLoaiDoanVaoRa | Lưu trữ danh mục phân loại đoàn vào ra |
| 108 | DM_PhanLoaiDoiTuong | Lưu trữ danh mục phân loại đối tượng |
| 109 | DM_PhanLoaiDoiTuongKHCN | Lưu trữ danh mục phân loại đối tượng khoa học công nghệ |
| 110 | DM_PhanLoaiHoiNghiHoiThao | Lưu trữ danh mục phân loại hội nghị, hội thảo |
| 111 | DM_PhanLoaiNhiemVuKHCN | Lưu trữ danh mục phân loại nhiệm vụ khoa học công nghệ |
| 112 | DM_PhanLoaiThu | Lưu trữ danh mục phân loại các khoản thu |
| 113 | DM_PhuongThucKhenThuong | Lưu trữ các phương thức khen thưởng |
| 114 | DM_QuanHam | Lưu trữ danh mục quân hàm |
| 115 | DM_QuocTich | Lưu trữ danh mục quốc tịch |
| 116 | DM_QuyetDinhTuChu | Lưu trữ danh mục quyết định tự chủ mở ngành |
| 117 | DM_SangCheGiaiPhap | Lưu trữ danh mục sáng chế giải pháp |
| 118 | DM_SinhVienNam | Lưu trữ danh mục sinh viên theo năm học |
| 119 | DM_TaiLieu | Lưu trữ danh mục loại tài liệu (Điện tử, Giấy) |
| 120 | DM_TapChiKhoaHocQuocTe | Lưu trữ danh mục tạp chí khoa học quốc tế |
| 121 | DM_TapChiTrongNuoc | Lưu trữ danh mục tạp chí trong nước |
| 122 | DM_ThiDuaGiaiThuongKhenThuong | Lưu trữ chi tiết các danh hiệu thi đua, giải thưởng, khen thưởng |
| 123 | DM_TiengDanToc | Lưu trữ danh mục tiếng dân tộc Việt Nam |
| 124 | DM_TinhThanhPho | Lưu trữ danh mục các tỉnh/thành phố Việt Nam |
| 125 | DM_TinhTrangCSVC | Lưu trữ danh mục tình trạng cơ sở vật chất |
| 126 | DM_TinhTrangGiaoVienHTQT | Lưu trữ danh mục tình trạng giáo viên hợp tác quốc tế |
| 127 | DM_TinhTrangHopDong | Lưu trữ danh mục tình trạng hợp đồng |
| 128 | DM_TinhTrangNhiemVuKHCN | Lưu trữ danh mục tình trạng nhiệm vụ khoa học công nghệ |
| 129 | DM_TinhTrangThietBi | Lưu trữ danh mục tình trạng thiết bị |
| 130 | DM_ToChucKiemDinh | Lưu trữ danh mục tổ chức kiểm định |
| 131 | DM_TonGiao | Lưu trữ danh mục tôn giáo |
| 132 | DM_TrangThaiCanBo | Lưu trữ danh mục trạng thái làm việc của cán bộ |
| 133 | DM_TrangThaiChuongTrinhDaoTao | Lưu trữ danh mục trạng thái chương trình đào tạo |
| 134 | DM_TrangThaiDaoTao | Lưu trữ danh mục trạng thái đào tạo ngành |
| 135 | DM_TrangThaiHoatDong | Lưu trữ danh mục trạng thái hoạt động của cơ sở |
| 136 | DM_TrangThaiHoc | Lưu trữ danh mục trạng thái học |
| 137 | DM_TrangThaiHopDong | Lưu trữ danh mục trạng thái hợp đồng |
| 138 | DM_TrangThaiLamViec | Lưu trữ danh mục trạng thái làm việc (Đang làm việc, Miễn nhiệm) |
| 139 | DM_TrangThaiSuDung | Lưu trữ danh mục trạng thái sử dụng tài sản |
| 140 | DM_TrangThaiSuDungCSVC | Lưu trữ danh mục trạng thái sử dụng cơ sở vật chất |
| 141 | DM_TrangThaiThucHienKHCN | Lưu trữ danh mục trạng thái thực hiện khoa học công nghệ |
| 142 | DM_TrangThaiVanBan | Lưu trữ danh mục trạng thái văn bản |
| 143 | DM_TrinhDoCanBo | Lưu trữ danh mục trình độ đào tạo của cán bộ |
| 144 | DM_TrinhDoDaoTao | Lưu trữ danh mục trình độ đào tạo |
| 145 | DM_TrinhDoLyLuanChinhTri | Lưu trữ danh mục trình độ lý luận chính trị |
| 146 | DM_TrinhDoQuanLyNhaNuoc | Lưu trữ danh mục trình độ quản lý Nhà nước |
| 147 | DM_TrinhDoTinHoc | Lưu trữ danh mục trình độ tin học |
| 148 | DM_TuChuMoNganh | Lưu trữ danh mục tự chủ mở ngành đào tạo |
| 149 | DM_VaiTroThamGia | Lưu trữ danh mục vai trò tham gia khoa học công nghệ |
| 150 | DM_VaiTroThamGiaDoanCongTac | Lưu trữ danh mục vai trò tham gia đoàn công tác |
| 151 | DM_ViTriLamViec | Lưu trữ danh mục vị trí làm việc của cán bộ |
| 152 | DM_ViTriViecLam | Lưu trữ các vị trí việc làm của người học |
| 153 | DM_XaPhuong | Lưu trữ danh mục xã/phường Việt Nam (FK đến TinhThanhPho) |
| 154 | DM_XepHangQ | Lưu trữ danh mục xếp hạng Q cho bài báo khoa học |

## Tài liệu kỹ thuật chi tiết

*   [Thiết kế cơ sở dữ liệu (Tables)](docs/TABLES.md): Chi tiết cấu trúc, kiểu dữ liệu, tham chiếu và ràng buộc của 154 bảng danh mục.

---