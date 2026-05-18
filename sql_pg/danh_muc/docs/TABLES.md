# Tables PostgreSQL - Danh Mục Dùng Chung

Tài liệu mô tả chi tiết các bảng danh mục dùng chung trong hệ thống.

> [!NOTE]
> Tất cả các bảng đều có khóa chính là `ID` (SERIAL) hoặc `Ma` và các trường audit `CreatedAt`, `UpdatedAt`.

---

## Tổng quan Tables

| # | Bảng | Mô tả |
|---|------|-------|
| 1 | [DM_BacLuong](#dm_bacluong) | Lưu trữ danh mục bậc lương |
| 2 | [DM_CapHoiNghi](#dm_caphoinghi) | Lưu trữ danh mục cấp hội nghị |
| 3 | [DM_CapKhenThuong](#dm_capkhenthuong) | Lưu trữ các cấp khen thưởng |
| 4 | [DM_ChuSoHuu](#dm_chusohuu) | Lưu trữ danh mục chủ sở hữu tài sản |
| 5 | [DM_ChucDanhGiangVien](#dm_chucdanhgiangvien) | Lưu trữ danh mục chức danh giảng viên |
| 6 | [DM_ChucDanhHoiDong](#dm_chucdanhhoidong) | Lưu trữ danh mục chức danh hội đồng |
| 7 | [DM_ChucDanhKhoaHoc](#dm_chucdanhkhoahoc) | Lưu trữ danh mục chức danh khoa học |
| 8 | [DM_ChucDanhNgheNghiep](#dm_chucdanhnghenghiep) | Lưu trữ danh mục chức danh nghề nghiệp cán bộ |
| 9 | [DM_ChucDanhNghienCuuKhoaHoc](#dm_chucdanhnghiencuukhoahoc) | Lưu trữ danh mục chức danh nghiên cứu khoa học |
| 10 | [DM_ChucDanhPhongBan](#dm_chucdanhphongban) | Lưu trữ danh mục chức danh phòng ban |
| 11 | [DM_ChucVu](#dm_chucvu) | Lưu trữ danh mục chức vụ cán bộ |
| 12 | [DM_ChucVuCoQuanCongTac](#dm_chucvucoquancongtac) | Lưu trữ danh mục chức vụ cơ quan công tác |
| 13 | [DM_ChuongTrinhDaoTao](#dm_chuongtrinhdaotao) | Lưu trữ danh mục chương trình đào tạo |
| 14 | [DM_CoQuanBanHanh](#dm_coquanbanhanh) | Lưu trữ danh mục cơ quan ban hành văn bản |
| 15 | [DM_CoQuanChuQuan](#dm_coquanchuquan) | Lưu trữ danh mục cơ quan chủ quản |
| 16 | [DM_CoSoChuQuan](#dm_cosochuquan) | Lưu trữ danh mục các cơ quan chủ quản |
| 17 | [DM_DanToc](#dm_dantoc) | Lưu trữ danh mục 55 dân tộc Việt Nam |
| 18 | [DM_DanhGiaCongChucVienChuc](#dm_danhgiacongchucvienchuc) | Lưu trữ danh mục đánh giá xếp loại công chức, viên chức |
| 19 | [DM_DanhGiaKQNVKHCN](#dm_danhgiakqnvkhcn) | Lưu trữ danh mục đánh giá kết quả nhiệm vụ khoa học công nghệ |
| 20 | [DM_DanhHieuVinhDuGiaiThuong](#dm_danhhieuvinhdugiaithuong) | Lưu trữ danh mục danh hiệu vinh dự và giải thưởng |
| 21 | [DM_DaoTaoGDQPAN](#dm_daotaogdqpan) | Lưu trữ danh mục đào tạo GDQPAN |
| 22 | [DM_DoiTuongChinhSach](#dm_doituongchinhsach) | Lưu trữ danh mục đối tượng chính sách |
| 23 | [DM_DoiTuongDauVao](#dm_doituongdauvao) | Lưu trữ danh mục đối tượng tuyển sinh |
| 24 | [DM_DoiTuongUuTien](#dm_doituonguutien) | Lưu trữ danh mục đối tượng ưu tiên tuyển sinh |
| 25 | [DM_DonViCapBang](#dm_donvicapbang) | Lưu trữ danh mục đơn vị cấp bằng |
| 26 | [DM_GioiTinh](#dm_gioitinh) | Lưu trữ danh mục giới tính |
| 27 | [DM_HangThuongBinh](#dm_hangthuongbinh) | Lưu trữ danh mục hạng thương binh |
| 28 | [DM_HeSoLuong](#dm_hesoluong) | Lưu trữ danh mục hệ số lương |
| 29 | [DM_HinhThucBoNhiem](#dm_hinhthucbonhiem) | Lưu trữ danh mục hình thức bổ nhiệm |
| 30 | [DM_HinhThucChuyenGiaoCongNghe](#dm_hinhthucchuyengiaocongnghe) | Lưu trữ danh mục hình thức chuyển giao công nghệ |
| 31 | [DM_HinhThucDaoTao](#dm_hinhthucdaotao) | Lưu trữ danh mục hình thức đào tạo |
| 32 | [DM_HinhThucDaoTaoTheoHTTS](#dm_hinhthucdaotaotheohtts) | Lưu trữ danh mục hình thức đào tạo theo hệ thống tuyển sinh |
| 33 | [DM_HinhThucDoanhNghiepKHCN](#dm_hinhthucdoanhnghiepkhcn) | Lưu trữ danh mục hình thức doanh nghiệp KHCN |
| 34 | [DM_HinhThucSoHuu](#dm_hinhthucsohuu) | Lưu trữ danh mục hình thức sở hữu |
| 35 | [DM_HinhThucSuDung](#dm_hinhthucsudung) | Lưu trữ danh mục hình thức sử dụng |
| 36 | [DM_HinhThucThamGiaGVDuocCuDiDaoTao](#dm_hinhthucthamgiagvduoccudidaotao) | Lưu trữ danh mục hình thức tham gia của giáo viên được cử đi đào tạo |
| 37 | [DM_HinhThucThanhLap](#dm_hinhthucthanhlap) | Lưu trữ danh mục hình thức thành lập cơ sở |
| 38 | [DM_HinhThucTuyenDung](#dm_hinhthuctuyendung) | Lưu trữ các hình thức tuyển dụng |
| 39 | [DM_HinhThucTuyenSinh](#dm_hinhthuctuyensinh) | Lưu trữ danh mục hình thức tuyển sinh |
| 40 | [DM_HoGiaDinhChinhSach](#dm_hogiadinhchinhsach) | Lưu trữ danh mục loại hộ gia đình chính sách |
| 41 | [DM_HoatDongTaiChinh](#dm_hoatdongtaichinh) | Lưu trữ danh mục các hoạt động tài chính |
| 42 | [DM_HocCheDaoTao](#dm_hocchedaotao) | Lưu trữ danh mục học chế đào tạo |
| 43 | [DM_HopTac](#dm_hoptac) | Lưu trữ danh mục hình thức hợp tác quốc tế |
| 44 | [DM_KetQuaKiemDinh](#dm_ketquakiemdinh) | Lưu trữ danh mục kết quả kiểm định |
| 45 | [DM_KhoiNganh](#dm_khoinganh) | Lưu trữ danh mục khối ngành |
| 46 | [DM_KhuVuc](#dm_khuvuc) | Lưu trữ danh mục khu vực |
| 47 | [DM_KhuVucTuyenSinh](#dm_khuvuctuyensinh) | Lưu trữ danh mục khu vực tuyển sinh |
| 48 | [DM_KhungNangLucNgoaiNgu](#dm_khungnanglucngoaingu) | Lưu trữ danh mục khung năng lực ngoại ngữ 6 bậc |
| 49 | [DM_LinhVucDaoTao](#dm_linhvucdaotao) | Lưu trữ danh mục lĩnh vực đào tạo |
| 50 | [DM_LinhVucNghienCuu](#dm_linhvucnghiencuu) | Lưu trữ danh mục lĩnh vực nghiên cứu |
| 51 | [DM_LinhVucNghienCuu_CSGD](#dm_linhvucnghiencuu_csgd) | Lưu trữ danh mục lĩnh vực nghiên cứu chi tiết cho CSGD |
| 52 | [DM_LoaiBoiDuong](#dm_loaiboiduong) | Lưu trữ danh mục loại bồi dưỡng |
| 53 | [DM_LoaiChuongTrinhDaoTao](#dm_loaichuongtrinhdaotao) | Lưu trữ danh mục loại chương trình đào tạo |
| 54 | [DM_LoaiChuongTrinhLienKetDaoTao](#dm_loaichuongtrinhlienketdaotao) | Lưu trữ danh mục loại chương trình liên kết đào tạo |
| 55 | [DM_LoaiCongTrinhCSVC](#dm_loaicongtrinhcsvc) | Lưu trữ danh mục loại công trình cơ sở vật chất |
| 56 | [DM_LoaiDeAnChuongTrinh](#dm_loaideanchuongtrinh) | Lưu trữ danh mục loại đề án chương trình |
| 57 | [DM_LoaiDeTai](#dm_loaidetai) | Lưu trữ danh mục loại đề tài nghiên cứu khoa học |
| 58 | [DM_LoaiGiaiThuongKHCN](#dm_loaigiaithuongkhcn) | Lưu trữ danh mục loại giải thưởng khoa học công nghệ |
| 59 | [DM_LoaiGiangVienQuocPhong](#dm_loaigiangvienquocphong) | Lưu trữ danh mục loại giảng viên quốc phòng |
| 60 | [DM_LoaiHinhCoSoDaoTao](#dm_loaihinhcosodaotao) | Lưu trữ danh mục loại hình cơ sở đào tạo |
| 61 | [DM_LoaiHinhDaoTao](#dm_loaihinhdaotao) | Lưu trữ danh mục loại hình đào tạo |
| 62 | [DM_LoaiHinhTruong](#dm_loaihinhtruong) | Lưu trữ danh mục loại hình trường |
| 63 | [DM_LoaiHocBong](#dm_loaihocbong) | Lưu trữ các loại học bổng |
| 64 | [DM_LoaiHocVien](#dm_loaihocvien) | Lưu trữ loại học viên |
| 65 | [DM_LoaiHopDong](#dm_loaihopdong) | Lưu trữ danh mục loại hợp đồng |
| 66 | [DM_LoaiKhuyetTat](#dm_loaikhuyettat) | Lưu trữ danh mục loại khuyết tật |
| 67 | [DM_LoaiKyLuat](#dm_loaikyluat) | Lưu trữ các loại kỷ luật người học |
| 68 | [DM_LoaiKyLuatCanBo](#dm_loaikyluatcanbo) | Lưu trữ danh mục loại kỷ luật cán bộ |
| 69 | [DM_LoaiLienKet](#dm_loailienket) | Lưu trữ danh mục loại liên kết |
| 70 | [DM_LoaiLuuHocSinh](#dm_loailuuhocsinh) | Lưu trữ danh mục loại lưu học sinh |
| 71 | [DM_LoaiNhiemVuBaoVeMoiTruong](#dm_loainhiemvubaovemoitruong) | Lưu trữ danh mục loại nhiệm vụ bảo vệ môi trường |
| 72 | [DM_LoaiPhongBan](#dm_loaiphongban) | Lưu trữ danh mục loại phòng ban |
| 73 | [DM_LoaiPhongHoc](#dm_loaiphonghoc) | Lưu trữ danh mục loại phòng học |
| 74 | [DM_LoaiPhongThiNghiem](#dm_loaiphongthinghiem) | Lưu trữ danh mục loại phòng thí nghiệm |
| 75 | [DM_LoaiQuyetDinh](#dm_loaiquyetdinh) | Lưu trữ danh mục loại quyết định |
| 76 | [DM_LoaiQuyetDinhCTDT](#dm_loaiquyetdinhctdt) | Lưu trữ danh mục loại quyết định chương trình đào tạo |
| 77 | [DM_LoaiSachTapChi](#dm_loaisachtapchi) | Lưu trữ danh mục loại sách/tạp chí |
| 78 | [DM_LoaiTaiSanTriTue](#dm_loaitaisantritue) | Lưu trữ danh mục loại tài sản trí tuệ |
| 79 | [DM_LoaiThamGiaKHCN](#dm_loaithamgiakhcn) | Lưu trữ danh mục loại tham gia khoa học công nghệ |
| 80 | [DM_LoaiThiDuaGiaiThuong](#dm_loaithiduagiaithuong) | Lưu trữ các loại thi đua, giải thưởng, khen thưởng |
| 81 | [DM_LoaiToChuc](#dm_loaitochuc) | Lưu trữ danh mục loại tổ chức cho module Hợp tác doanh nghiệp |
| 82 | [DM_LoaiTotNghiep](#dm_loaitotnghiep) | Lưu trữ danh mục loại tốt nghiệp |
| 83 | [DM_LoaiVanBan](#dm_loaivanban) | Lưu trữ danh mục loại văn bản |
| 84 | [DM_LoaiViPham](#dm_loaivipham) | Lưu trữ các loại vi phạm của người học |
| 85 | [DM_LuaChon](#dm_luachon) | Lưu trữ các giá trị lựa chọn Có/Không |
| 86 | [DM_MaDauMoiLienHe](#dm_madaumoilienhe) | Lưu trữ danh mục mã đầu mối liên hệ |
| 87 | [DM_MucDichSuDungCSVC](#dm_mucdichsudungcsvc) | Lưu trữ danh mục mục đích sử dụng cơ sở vật chất |
| 88 | [DM_MucDichSuDungDat](#dm_mucdichsudungdat) | Lưu trữ danh mục mục đích sử dụng đất |
| 89 | [DM_MucGiaiThuongKHCN](#dm_mucgiaithuongkhcn) | Lưu trữ danh mục mức giải thưởng khoa học công nghệ |
| 90 | [DM_MucTieuNhiemVuKHCN](#dm_muctieunhiemvukhcn) | Lưu trữ danh mục mục tiêu nhiệm vụ khoa học công nghệ |
| 91 | [DM_Ngach](#dm_ngach) | Lưu trữ danh mục ngạch công chức viên chức |
| 92 | [DM_NganhDaoTao](#dm_nganhdaotao) | Lưu trữ danh mục ngành đào tạo |
| 93 | [DM_NganhKinhTe](#dm_nganhkinhte) | Lưu trữ danh mục ngành kinh tế |
| 94 | [DM_NgoaiNgu](#dm_ngoaingu) | Lưu trữ danh mục ngoại ngữ |
| 95 | [DM_NguonKinhPhi](#dm_nguonkinhphi) | Lưu trữ danh mục nguồn kinh phí |
| 96 | [DM_NguonKinhPhiDeAn](#dm_nguonkinhphidean) | Lưu trữ danh mục nguồn kinh phí đề án |
| 97 | [DM_NguonKinhPhiGiaoVienHTQT](#dm_nguonkinhphigiaovienhtqt) | Lưu trữ danh mục nguồn kinh phí giáo viên hợp tác quốc tế |
| 98 | [DM_NguonKinhPhiHTQT](#dm_nguonkinhphihtqt) | Lưu trữ danh mục nguồn kinh phí hợp tác quốc tế |
| 99 | [DM_NguonKinhPhiKHCN](#dm_nguonkinhphikhcn) | Lưu trữ danh mục nguồn kinh phí khoa học công nghệ |
| 100 | [DM_NguonKinhPhiLuuHocSinh](#dm_nguonkinhphiluuhocsinh) | Lưu trữ danh mục nguồn kinh phí lưu học sinh |
| 101 | [DM_NhomNganh](#dm_nhomnganh) | Lưu trữ danh mục nhóm ngành đào tạo |
| 102 | [DM_NoiDungHoatDongTaiVN](#dm_noidunghoatdongtaivn) | Lưu trữ danh mục nội dung hoạt động tại Việt Nam |
| 103 | [DM_PhanCapNhiemVuKHCN](#dm_phancapnhiemvukhcn) | Lưu trữ danh mục phân cấp nhiệm vụ khoa học công nghệ |
| 104 | [DM_PhanLoaiBaiBaoKhoaHoc](#dm_phanloaibaibaokhoahoc) | Lưu trữ danh mục phân loại bài báo khoa học |
| 105 | [DM_PhanLoaiCSVC](#dm_phanloaicsvc) | Lưu trữ danh mục phân loại cơ sở vật chất |
| 106 | [DM_PhanLoaiCoSo](#dm_phanloaicoso) | Lưu trữ danh mục phân loại cơ sở giáo dục |
| 107 | [DM_PhanLoaiDoanVaoRa](#dm_phanloaidoanvaora) | Lưu trữ danh mục phân loại đoàn vào ra |
| 108 | [DM_PhanLoaiDoiTuong](#dm_phanloaidoituong) | Lưu trữ danh mục phân loại đối tượng |
| 109 | [DM_PhanLoaiDoiTuongKHCN](#dm_phanloaidoituongkhcn) | Lưu trữ danh mục phân loại đối tượng khoa học công nghệ |
| 110 | [DM_PhanLoaiHoiNghiHoiThao](#dm_phanloaihoinghihoithao) | Lưu trữ danh mục phân loại hội nghị, hội thảo |
| 111 | [DM_PhanLoaiNhiemVuKHCN](#dm_phanloainhiemvukhcn) | Lưu trữ danh mục phân loại nhiệm vụ khoa học công nghệ |
| 112 | [DM_PhanLoaiThu](#dm_phanloaithu) | Lưu trữ danh mục phân loại các khoản thu |
| 113 | [DM_PhuongThucKhenThuong](#dm_phuongthuckhenthuong) | Lưu trữ các phương thức khen thưởng |
| 114 | [DM_QuanHam](#dm_quanham) | Lưu trữ danh mục quân hàm |
| 115 | [DM_QuocTich](#dm_quoctich) | Lưu trữ danh mục quốc tịch |
| 116 | [DM_QuyetDinhTuChu](#dm_quyetdinhtuchu) | Lưu trữ danh mục quyết định tự chủ mở ngành |
| 117 | [DM_SangCheGiaiPhap](#dm_sangchegiaiphap) | Lưu trữ danh mục sáng chế giải pháp |
| 118 | [DM_SinhVienNam](#dm_sinhviennam) | Lưu trữ danh mục sinh viên theo năm học |
| 119 | [DM_TaiLieu](#dm_tailieu) | Lưu trữ danh mục loại tài liệu (Điện tử, Giấy) |
| 120 | [DM_TapChiKhoaHocQuocTe](#dm_tapchikhoahocquocte) | Lưu trữ danh mục tạp chí khoa học quốc tế |
| 121 | [DM_TapChiTrongNuoc](#dm_tapchitrongnuoc) | Lưu trữ danh mục tạp chí trong nước |
| 122 | [DM_ThiDuaGiaiThuongKhenThuong](#dm_thiduagiaithuongkhenthuong) | Lưu trữ chi tiết các danh hiệu thi đua, giải thưởng, khen thưởng |
| 123 | [DM_TiengDanToc](#dm_tiengdantoc) | Lưu trữ danh mục tiếng dân tộc Việt Nam |
| 124 | [DM_TinhThanhPho](#dm_tinhthanhpho) | Lưu trữ danh mục các tỉnh/thành phố Việt Nam |
| 125 | [DM_TinhTrangCSVC](#dm_tinhtrangcsvc) | Lưu trữ danh mục tình trạng cơ sở vật chất |
| 126 | [DM_TinhTrangGiaoVienHTQT](#dm_tinhtranggiaovienhtqt) | Lưu trữ danh mục tình trạng giáo viên hợp tác quốc tế |
| 127 | [DM_TinhTrangHopDong](#dm_tinhtranghopdong) | Lưu trữ danh mục tình trạng hợp đồng |
| 128 | [DM_TinhTrangNhiemVuKHCN](#dm_tinhtrangnhiemvukhcn) | Lưu trữ danh mục tình trạng nhiệm vụ khoa học công nghệ |
| 129 | [DM_TinhTrangThietBi](#dm_tinhtrangthietbi) | Lưu trữ danh mục tình trạng thiết bị |
| 130 | [DM_ToChucKiemDinh](#dm_tochuckiemdinh) | Lưu trữ danh mục tổ chức kiểm định |
| 131 | [DM_TonGiao](#dm_tongiao) | Lưu trữ danh mục tôn giáo |
| 132 | [DM_TrangThaiCanBo](#dm_trangthaicanbo) | Lưu trữ danh mục trạng thái làm việc của cán bộ |
| 133 | [DM_TrangThaiChuongTrinhDaoTao](#dm_trangthaichuongtrinhdaotao) | Lưu trữ danh mục trạng thái chương trình đào tạo |
| 134 | [DM_TrangThaiDaoTao](#dm_trangthaidaotao) | Lưu trữ danh mục trạng thái đào tạo ngành |
| 135 | [DM_TrangThaiHoatDong](#dm_trangthaihoatdong) | Lưu trữ danh mục trạng thái hoạt động của cơ sở |
| 136 | [DM_TrangThaiHoc](#dm_trangthaihoc) | Lưu trữ danh mục trạng thái học |
| 137 | [DM_TrangThaiHopDong](#dm_trangthaihopdong) | Lưu trữ danh mục trạng thái hợp đồng |
| 138 | [DM_TrangThaiLamViec](#dm_trangthailamviec) | Lưu trữ danh mục trạng thái làm việc (Đang làm việc, Miễn nhiệm) |
| 139 | [DM_TrangThaiSuDung](#dm_trangthaisudung) | Lưu trữ danh mục trạng thái sử dụng tài sản |
| 140 | [DM_TrangThaiSuDungCSVC](#dm_trangthaisudungcsvc) | Lưu trữ danh mục trạng thái sử dụng cơ sở vật chất |
| 141 | [DM_TrangThaiThucHienKHCN](#dm_trangthaithuchienkhcn) | Lưu trữ danh mục trạng thái thực hiện khoa học công nghệ |
| 142 | [DM_TrangThaiVanBan](#dm_trangthaivanban) | Lưu trữ danh mục trạng thái văn bản |
| 143 | [DM_TrinhDoCanBo](#dm_trinhdocanbo) | Lưu trữ danh mục trình độ đào tạo của cán bộ |
| 144 | [DM_TrinhDoDaoTao](#dm_trinhdodaotao) | Lưu trữ danh mục trình độ đào tạo |
| 145 | [DM_TrinhDoLyLuanChinhTri](#dm_trinhdolyluanchinhtri) | Lưu trữ danh mục trình độ lý luận chính trị |
| 146 | [DM_TrinhDoQuanLyNhaNuoc](#dm_trinhdoquanlynhanuoc) | Lưu trữ danh mục trình độ quản lý Nhà nước |
| 147 | [DM_TrinhDoTinHoc](#dm_trinhdotinhoc) | Lưu trữ danh mục trình độ tin học |
| 148 | [DM_TuChuMoNganh](#dm_tuchumonganh) | Lưu trữ danh mục tự chủ mở ngành đào tạo |
| 149 | [DM_VaiTroThamGia](#dm_vaitrothamgia) | Lưu trữ danh mục vai trò tham gia khoa học công nghệ |
| 150 | [DM_VaiTroThamGiaDoanCongTac](#dm_vaitrothamgiadoancongtac) | Lưu trữ danh mục vai trò tham gia đoàn công tác |
| 151 | [DM_ViTriLamViec](#dm_vitrilamviec) | Lưu trữ danh mục vị trí làm việc của cán bộ |
| 152 | [DM_ViTriViecLam](#dm_vitrivieclam) | Lưu trữ các vị trí việc làm của người học |
| 153 | [DM_XaPhuong](#dm_xaphuong) | Lưu trữ danh mục xã/phường Việt Nam |
| 154 | [DM_XepHangQ](#dm_xephangq) | Lưu trữ danh mục xếp hạng Q cho bài báo khoa học |

---

## [DM_BacLuong](../tables/DM_BacLuong.sql)

Lưu trữ danh mục bậc lương

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenBac** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_CapHoiNghi](../tables/DM_CapHoiNghi.sql)

Lưu trữ danh mục cấp hội nghị

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenCapHoiNghi** | VARCHAR(100) | NOT NULL |  |  |

---

## [DM_CapKhenThuong](../tables/DM_CapKhenThuong.sql)

Lưu trữ các cấp khen thưởng

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **Ten** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_ChuSoHuu](../tables/DM_ChuSoHuu.sql)

Lưu trữ danh mục chủ sở hữu tài sản

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(10) | **PK** |  |  |
| 2 | **Ten** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_ChucDanhGiangVien](../tables/DM_ChucDanhGiangVien.sql)

Lưu trữ danh mục chức danh giảng viên

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenChucDanh** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_ChucDanhHoiDong](../tables/DM_ChucDanhHoiDong.sql)

Lưu trữ danh mục chức danh hội đồng

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenChucDanh** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_ChucDanhKhoaHoc](../tables/DM_ChucDanhKhoaHoc.sql)

Lưu trữ danh mục chức danh khoa học

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenChucDanh** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_ChucDanhNgheNghiep](../tables/DM_ChucDanhNgheNghiep.sql)

Lưu trữ danh mục chức danh nghề nghiệp cán bộ

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenChucDanh** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_ChucDanhNghienCuuKhoaHoc](../tables/DM_ChucDanhNghienCuuKhoaHoc.sql)

Lưu trữ danh mục chức danh nghiên cứu khoa học

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(10) | **PK** |  |  |
| 2 | **TenChucDanh** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_ChucDanhPhongBan](../tables/DM_ChucDanhPhongBan.sql)

Lưu trữ danh mục chức danh phòng ban

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenChucDanh** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_ChucVu](../tables/DM_ChucVu.sql)

Lưu trữ danh mục chức vụ cán bộ

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(10) | **PK** |  |  |
| 2 | **TenChucVu** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_ChucVuCoQuanCongTac](../tables/DM_ChucVuCoQuanCongTac.sql)

Lưu trữ danh mục chức vụ cơ quan công tác

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenChucVu** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_ChuongTrinhDaoTao](../tables/DM_ChuongTrinhDaoTao.sql)

Lưu trữ danh mục chương trình đào tạo

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenChuongTrinh** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_CoQuanBanHanh](../tables/DM_CoQuanBanHanh.sql)

Lưu trữ danh mục cơ quan ban hành văn bản

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenCoQuan** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_CoQuanChuQuan](../tables/DM_CoQuanChuQuan.sql)

Lưu trữ danh mục cơ quan chủ quản

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(50) | **PK** |  |  |
| 2 | **TenCoQuanChuQuan** | VARCHAR(500) | NOT NULL |  |  |

---

## [DM_CoSoChuQuan](../tables/DM_CoSoChuQuan.sql)

Lưu trữ danh mục các cơ quan chủ quản

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(2) | **PK** |  |  |
| 2 | **TenCoQuanChuQuan** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_DanToc](../tables/DM_DanToc.sql)

Lưu trữ danh mục 55 dân tộc Việt Nam

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenDanToc** | VARCHAR(100) | NOT NULL |  |  |

---

## [DM_DanhGiaCongChucVienChuc](../tables/DM_DanhGiaCongChucVienChuc.sql)

Lưu trữ danh mục đánh giá xếp loại công chức, viên chức

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(10) | **PK** |  |  |
| 2 | **TenDanhGia** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_DanhGiaKQNVKHCN](../tables/DM_DanhGiaKQNVKHCN.sql)

Lưu trữ danh mục đánh giá kết quả nhiệm vụ khoa học công nghệ

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(50) | **PK** |  |  |
| 2 | **TenKetQuaDoc** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_DanhHieuVinhDuGiaiThuong](../tables/DM_DanhHieuVinhDuGiaiThuong.sql)

Lưu trữ danh mục danh hiệu vinh dự và giải thưởng

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenDanhHieu** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_DaoTaoGDQPAN](../tables/DM_DaoTaoGDQPAN.sql)

Lưu trữ danh mục đào tạo GDQPAN

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenDaoTao** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_DoiTuongChinhSach](../tables/DM_DoiTuongChinhSach.sql)

Lưu trữ danh mục đối tượng chính sách

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenDoiTuong** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_DoiTuongDauVao](../tables/DM_DoiTuongDauVao.sql)

Lưu trữ danh mục đối tượng tuyển sinh

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenDoiTuong** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_DoiTuongUuTien](../tables/DM_DoiTuongUuTien.sql)

Lưu trữ danh mục đối tượng ưu tiên tuyển sinh

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(2) | **PK** |  |  |
| 2 | **TenDoiTuong** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_DonViCapBang](../tables/DM_DonViCapBang.sql)

Lưu trữ danh mục đơn vị cấp bằng

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenDonVi** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_GioiTinh](../tables/DM_GioiTinh.sql)

Lưu trữ danh mục giới tính

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(2) | **PK** |  |  |
| 2 | **TenGioiTinh** | VARCHAR(50) | NOT NULL |  |  |

---

## [DM_HangThuongBinh](../tables/DM_HangThuongBinh.sql)

Lưu trữ danh mục hạng thương binh

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenHang** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_HeSoLuong](../tables/DM_HeSoLuong.sql)

Lưu trữ danh mục hệ số lương

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **HeSo** | VARCHAR(20) | NOT NULL |  |  |

---

## [DM_HinhThucBoNhiem](../tables/DM_HinhThucBoNhiem.sql)

Lưu trữ danh mục hình thức bổ nhiệm

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenHinhThuc** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_HinhThucChuyenGiaoCongNghe](../tables/DM_HinhThucChuyenGiaoCongNghe.sql)

Lưu trữ danh mục hình thức chuyển giao công nghệ

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(50) | **PK** |  |  |
| 2 | **TenHinhThuc** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_HinhThucDaoTao](../tables/DM_HinhThucDaoTao.sql)

Lưu trữ danh mục hình thức đào tạo

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(10) | **PK** |  |  |
| 2 | **TenHinhThuc** | VARCHAR(100) | NOT NULL |  |  |

---

## [DM_HinhThucDaoTaoTheoHTTS](../tables/DM_HinhThucDaoTaoTheoHTTS.sql)

Lưu trữ danh mục hình thức đào tạo theo hệ thống tuyển sinh

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **Ten** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_HinhThucDoanhNghiepKHCN](../tables/DM_HinhThucDoanhNghiepKHCN.sql)

Lưu trữ danh mục hình thức doanh nghiệp KHCN

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(50) | **PK** |  |  |
| 2 | **TenHinhThucDoanhNghiep** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_HinhThucSoHuu](../tables/DM_HinhThucSoHuu.sql)

Lưu trữ danh mục hình thức sở hữu

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **Ten** | VARCHAR(255) | NOT NULL |  |  |
| 3 | **TenTiengAnh** | VARCHAR(255) |  |  |  |
| 4 | **GhiChu** | TEXT |  |  |  |

---

## [DM_HinhThucSuDung](../tables/DM_HinhThucSuDung.sql)

Lưu trữ danh mục hình thức sử dụng

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **Ten** | VARCHAR(255) | NOT NULL |  |  |
| 3 | **TenTiengAnh** | VARCHAR(255) |  |  |  |
| 4 | **GhiChu** | TEXT |  |  |  |

---

## [DM_HinhThucThamGiaGVDuocCuDiDaoTao](../tables/DM_HinhThucThamGiaGVDuocCuDiDaoTao.sql)

Lưu trữ danh mục hình thức tham gia của giáo viên được cử đi đào tạo

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenHinhThuc** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_HinhThucThanhLap](../tables/DM_HinhThucThanhLap.sql)

Lưu trữ danh mục hình thức thành lập cơ sở

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenHinhThuc** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_HinhThucTuyenDung](../tables/DM_HinhThucTuyenDung.sql)

Lưu trữ các hình thức tuyển dụng

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **Ten** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_HinhThucTuyenSinh](../tables/DM_HinhThucTuyenSinh.sql)

Lưu trữ danh mục hình thức tuyển sinh

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenHinhThuc** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_HoGiaDinhChinhSach](../tables/DM_HoGiaDinhChinhSach.sql)

Lưu trữ danh mục loại hộ gia đình chính sách

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenLoaiHo** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_HoatDongTaiChinh](../tables/DM_HoatDongTaiChinh.sql)

Lưu trữ danh mục các hoạt động tài chính

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **Ten** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_HocCheDaoTao](../tables/DM_HocCheDaoTao.sql)

Lưu trữ danh mục học chế đào tạo

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenHocChe** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_HopTac](../tables/DM_HopTac.sql)

Lưu trữ danh mục hình thức hợp tác quốc tế

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenHinhThuc** | VARCHAR(500) | NOT NULL |  |  |

---

## [DM_KetQuaKiemDinh](../tables/DM_KetQuaKiemDinh.sql)

Lưu trữ danh mục kết quả kiểm định

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(2) | **PK** |  |  |
| 2 | **TenKetQua** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_KhoiNganh](../tables/DM_KhoiNganh.sql)

Lưu trữ danh mục khối ngành

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(10) | **PK** |  |  |
| 2 | **TenKhoiNganh** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_KhuVuc](../tables/DM_KhuVuc.sql)

Lưu trữ danh mục khu vực

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenKhuVuc** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_KhuVucTuyenSinh](../tables/DM_KhuVucTuyenSinh.sql)

Lưu trữ danh mục khu vực tuyển sinh

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenKhuVuc** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_KhungNangLucNgoaiNgu](../tables/DM_KhungNangLucNgoaiNgu.sql)

Lưu trữ danh mục khung năng lực ngoại ngữ 6 bậc

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenBac** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_LinhVucDaoTao](../tables/DM_LinhVucDaoTao.sql)

Lưu trữ danh mục lĩnh vực đào tạo

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenLinhVuc** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_LinhVucNghienCuu](../tables/DM_LinhVucNghienCuu.sql)

Lưu trữ danh mục lĩnh vực nghiên cứu

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenLinhVuc** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_LinhVucNghienCuu_CSGD](../tables/DM_LinhVucNghienCuu_CSGD.sql)

Lưu trữ danh mục lĩnh vực nghiên cứu chi tiết cho CSGD

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenLinhVuc** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_LoaiBoiDuong](../tables/DM_LoaiBoiDuong.sql)

Lưu trữ danh mục loại bồi dưỡng

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(10) | **PK** |  |  |
| 2 | **TenLoaiBoiDuong** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_LoaiChuongTrinhDaoTao](../tables/DM_LoaiChuongTrinhDaoTao.sql)

Lưu trữ danh mục loại chương trình đào tạo

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenLoaiHinh** | VARCHAR(500) | NOT NULL |  |  |

---

## [DM_LoaiChuongTrinhLienKetDaoTao](../tables/DM_LoaiChuongTrinhLienKetDaoTao.sql)

Lưu trữ danh mục loại chương trình liên kết đào tạo

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenLoai** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_LoaiCongTrinhCSVC](../tables/DM_LoaiCongTrinhCSVC.sql)

Lưu trữ danh mục loại công trình cơ sở vật chất

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **Ten** | VARCHAR(255) | NOT NULL |  |  |
| 3 | **TenTiengAnh** | VARCHAR(255) |  |  |  |
| 4 | **GhiChu** | TEXT |  |  |  |

---

## [DM_LoaiDeAnChuongTrinh](../tables/DM_LoaiDeAnChuongTrinh.sql)

Lưu trữ danh mục loại đề án chương trình

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **Ten** | VARCHAR(255) | NOT NULL |  |  |
| 3 | **TenTiengAnh** | VARCHAR(255) |  |  |  |
| 4 | **GhiChu** | TEXT |  |  |  |

---

## [DM_LoaiDeTai](../tables/DM_LoaiDeTai.sql)

Lưu trữ danh mục loại đề tài nghiên cứu khoa học

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(50) | **PK** |  |  |
| 2 | **TenLoaiDeTai** | VARCHAR(500) | NOT NULL |  |  |

---

## [DM_LoaiGiaiThuongKHCN](../tables/DM_LoaiGiaiThuongKHCN.sql)

Lưu trữ danh mục loại giải thưởng khoa học công nghệ

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(50) | **PK** |  |  |
| 2 | **TenLoaiGiaiThuong** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_LoaiGiangVienQuocPhong](../tables/DM_LoaiGiangVienQuocPhong.sql)

Lưu trữ danh mục loại giảng viên quốc phòng

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenLoai** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_LoaiHinhCoSoDaoTao](../tables/DM_LoaiHinhCoSoDaoTao.sql)

Lưu trữ danh mục loại hình cơ sở đào tạo

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenLoaiCoSo** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_LoaiHinhDaoTao](../tables/DM_LoaiHinhDaoTao.sql)

Lưu trữ danh mục loại hình đào tạo

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenLoaiHinh** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_LoaiHinhTruong](../tables/DM_LoaiHinhTruong.sql)

Lưu trữ danh mục loại hình trường

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenLoaiHinh** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_LoaiHocBong](../tables/DM_LoaiHocBong.sql)

Lưu trữ các loại học bổng

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **Ten** | VARCHAR(500) | NOT NULL |  |  |

---

## [DM_LoaiHocVien](../tables/DM_LoaiHocVien.sql)

Lưu trữ loại học viên

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **Ten** | VARCHAR(100) | NOT NULL |  |  |

---

## [DM_LoaiHopDong](../tables/DM_LoaiHopDong.sql)

Lưu trữ danh mục loại hợp đồng

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(10) | **PK** |  |  |
| 2 | **TenLoai** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_LoaiKhuyetTat](../tables/DM_LoaiKhuyetTat.sql)

Lưu trữ danh mục loại khuyết tật

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(2) | **PK** |  |  |
| 2 | **TenLoaiKhuyetTat** | VARCHAR(100) | NOT NULL |  |  |

---

## [DM_LoaiKyLuat](../tables/DM_LoaiKyLuat.sql)

Lưu trữ các loại kỷ luật người học

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **Ten** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_LoaiKyLuatCanBo](../tables/DM_LoaiKyLuatCanBo.sql)

Lưu trữ danh mục loại kỷ luật cán bộ

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenLoaiKyLuat** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_LoaiLienKet](../tables/DM_LoaiLienKet.sql)

Lưu trữ danh mục loại liên kết

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(2) | **PK** |  |  |
| 2 | **TenLienKet** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_LoaiLuuHocSinh](../tables/DM_LoaiLuuHocSinh.sql)

Lưu trữ danh mục loại lưu học sinh

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenLoai** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_LoaiNhiemVuBaoVeMoiTruong](../tables/DM_LoaiNhiemVuBaoVeMoiTruong.sql)

Lưu trữ danh mục loại nhiệm vụ bảo vệ môi trường

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(50) | **PK** |  |  |
| 2 | **TenLoaiNhiemVu** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_LoaiPhongBan](../tables/DM_LoaiPhongBan.sql)

Lưu trữ danh mục loại phòng ban

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(50) | **PK** |  |  |
| 2 | **TenLoaiPhongBan** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_LoaiPhongHoc](../tables/DM_LoaiPhongHoc.sql)

Lưu trữ danh mục loại phòng học

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **Ten** | VARCHAR(255) | NOT NULL |  |  |
| 3 | **TenTiengAnh** | VARCHAR(255) |  |  |  |
| 4 | **GhiChu** | TEXT |  |  |  |

---

## [DM_LoaiPhongThiNghiem](../tables/DM_LoaiPhongThiNghiem.sql)

Lưu trữ danh mục loại phòng thí nghiệm

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **Ten** | VARCHAR(255) | NOT NULL |  |  |
| 3 | **TenTiengAnh** | VARCHAR(255) |  |  |  |
| 4 | **GhiChu** | TEXT |  |  |  |

---

## [DM_LoaiQuyetDinh](../tables/DM_LoaiQuyetDinh.sql)

Lưu trữ danh mục loại quyết định

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenLoai** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_LoaiQuyetDinhCTDT](../tables/DM_LoaiQuyetDinhCTDT.sql)

Lưu trữ danh mục loại quyết định chương trình đào tạo

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(2) | **PK** |  |  |
| 2 | **TenQuyetDinh** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_LoaiSachTapChi](../tables/DM_LoaiSachTapChi.sql)

Lưu trữ danh mục loại sách/tạp chí

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(50) | **PK** |  |  |
| 2 | **TenLoaiSachTapChi** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_LoaiTaiSanTriTue](../tables/DM_LoaiTaiSanTriTue.sql)

Lưu trữ danh mục loại tài sản trí tuệ

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(50) | **PK** |  |  |
| 2 | **TenLoaiTaiSanTriTue** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_LoaiThamGiaKHCN](../tables/DM_LoaiThamGiaKHCN.sql)

Lưu trữ danh mục loại tham gia khoa học công nghệ

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(50) | **PK** |  |  |
| 2 | **TenLoaiThamGia** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_LoaiThiDuaGiaiThuong](../tables/DM_LoaiThiDuaGiaiThuong.sql)

Lưu trữ các loại thi đua, giải thưởng, khen thưởng

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **Ten** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_LoaiToChuc](../tables/DM_LoaiToChuc.sql)

Lưu trữ danh mục loại tổ chức cho module Hợp tác doanh nghiệp

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenLoai** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_LoaiTotNghiep](../tables/DM_LoaiTotNghiep.sql)

Lưu trữ danh mục loại tốt nghiệp

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(2) | **PK** |  |  |
| 2 | **TenLoaiTotNghiep** | VARCHAR(50) | NOT NULL |  |  |

---

## [DM_LoaiVanBan](../tables/DM_LoaiVanBan.sql)

Lưu trữ danh mục loại văn bản

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(2) | **PK** |  |  |
| 2 | **TenLoaiVanBan** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_LoaiViPham](../tables/DM_LoaiViPham.sql)

Lưu trữ các loại vi phạm của người học

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(2) | **PK** |  |  |
| 2 | **Ten** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_LuaChon](../tables/DM_LuaChon.sql)

Lưu trữ các giá trị lựa chọn Có/Không

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **Ten** | VARCHAR(50) | NOT NULL |  |  |

---

## [DM_MaDauMoiLienHe](../tables/DM_MaDauMoiLienHe.sql)

Lưu trữ danh mục mã đầu mối liên hệ

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenDauMoi** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_MucDichSuDungCSVC](../tables/DM_MucDichSuDungCSVC.sql)

Lưu trữ danh mục mục đích sử dụng cơ sở vật chất

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **Ten** | VARCHAR(255) | NOT NULL |  |  |
| 3 | **TenTiengAnh** | VARCHAR(255) |  |  |  |
| 4 | **GhiChu** | TEXT |  |  |  |

---

## [DM_MucDichSuDungDat](../tables/DM_MucDichSuDungDat.sql)

Lưu trữ danh mục mục đích sử dụng đất

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **Ten** | VARCHAR(255) | NOT NULL |  |  |
| 3 | **TenTiengAnh** | VARCHAR(255) |  |  |  |
| 4 | **GhiChu** | TEXT |  |  |  |

---

## [DM_MucGiaiThuongKHCN](../tables/DM_MucGiaiThuongKHCN.sql)

Lưu trữ danh mục mức giải thưởng khoa học công nghệ

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(50) | **PK** |  |  |
| 2 | **TenMucGiaiThuong** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_MucTieuNhiemVuKHCN](../tables/DM_MucTieuNhiemVuKHCN.sql)

Lưu trữ danh mục mục tiêu nhiệm vụ khoa học công nghệ

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(50) | **PK** |  |  |
| 2 | **TenMucTieu** | VARCHAR(500) | NOT NULL |  |  |

---

## [DM_Ngach](../tables/DM_Ngach.sql)

Lưu trữ danh mục ngạch công chức viên chức

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(20) | **PK** |  |  |
| 2 | **TenNgach** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_NganhDaoTao](../tables/DM_NganhDaoTao.sql)

Lưu trữ danh mục ngành đào tạo

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(20) | **PK** |  |  |
| 2 | **TenNganh** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_NganhKinhTe](../tables/DM_NganhKinhTe.sql)

Lưu trữ danh mục ngành kinh tế

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(50) | **PK** |  |  |
| 2 | **TenNganhKinhTe** | VARCHAR(500) | NOT NULL |  |  |

---

## [DM_NgoaiNgu](../tables/DM_NgoaiNgu.sql)

Lưu trữ danh mục ngoại ngữ

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(10) | **PK** |  |  |
| 2 | **TenNgoaiNgu** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_NguonKinhPhi](../tables/DM_NguonKinhPhi.sql)

Lưu trữ danh mục nguồn kinh phí

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenNguon** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_NguonKinhPhiDeAn](../tables/DM_NguonKinhPhiDeAn.sql)

Lưu trữ danh mục nguồn kinh phí đề án

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenNguonKinhPhi** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_NguonKinhPhiGiaoVienHTQT](../tables/DM_NguonKinhPhiGiaoVienHTQT.sql)

Lưu trữ danh mục nguồn kinh phí giáo viên hợp tác quốc tế

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenNguonKinhPhi** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_NguonKinhPhiHTQT](../tables/DM_NguonKinhPhiHTQT.sql)

Lưu trữ danh mục nguồn kinh phí hợp tác quốc tế

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenNguonKinhPhi** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_NguonKinhPhiKHCN](../tables/DM_NguonKinhPhiKHCN.sql)

Lưu trữ danh mục nguồn kinh phí khoa học công nghệ

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(50) | **PK** |  |  |
| 2 | **TenNguonKinhPhi** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_NguonKinhPhiLuuHocSinh](../tables/DM_NguonKinhPhiLuuHocSinh.sql)

Lưu trữ danh mục nguồn kinh phí lưu học sinh

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenNguonKinhPhi** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_NhomNganh](../tables/DM_NhomNganh.sql)

Lưu trữ danh mục nhóm ngành đào tạo

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(10) | **PK** |  |  |
| 2 | **TenNhomNganh** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_NoiDungHoatDongTaiVN](../tables/DM_NoiDungHoatDongTaiVN.sql)

Lưu trữ danh mục nội dung hoạt động tại Việt Nam

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenNoiDung** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_PhanCapNhiemVuKHCN](../tables/DM_PhanCapNhiemVuKHCN.sql)

Lưu trữ danh mục phân cấp nhiệm vụ khoa học công nghệ

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(50) | **PK** |  |  |
| 2 | **TenPhanCap** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_PhanLoaiBaiBaoKhoaHoc](../tables/DM_PhanLoaiBaiBaoKhoaHoc.sql)

Lưu trữ danh mục phân loại bài báo khoa học

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(50) | **PK** |  |  |
| 2 | **TenPhanLoaiBaiBao** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_PhanLoaiCSVC](../tables/DM_PhanLoaiCSVC.sql)

Lưu trữ danh mục phân loại cơ sở vật chất

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **Ten** | VARCHAR(255) | NOT NULL |  |  |
| 3 | **TenTiengAnh** | VARCHAR(255) |  |  |  |
| 4 | **GhiChu** | TEXT |  |  |  |

---

## [DM_PhanLoaiCoSo](../tables/DM_PhanLoaiCoSo.sql)

Lưu trữ danh mục phân loại cơ sở giáo dục

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(2) | **PK** |  |  |
| 2 | **TenPhanLoai** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_PhanLoaiDoanVaoRa](../tables/DM_PhanLoaiDoanVaoRa.sql)

Lưu trữ danh mục phân loại đoàn vào ra

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenPhanLoai** | VARCHAR(100) | NOT NULL |  |  |

---

## [DM_PhanLoaiDoiTuong](../tables/DM_PhanLoaiDoiTuong.sql)

Lưu trữ danh mục phân loại đối tượng

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenPhanLoai** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_PhanLoaiDoiTuongKHCN](../tables/DM_PhanLoaiDoiTuongKHCN.sql)

Lưu trữ danh mục phân loại đối tượng khoa học công nghệ

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(50) | **PK** |  |  |
| 2 | **TenPhanLoaiDoiTuong** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_PhanLoaiHoiNghiHoiThao](../tables/DM_PhanLoaiHoiNghiHoiThao.sql)

Lưu trữ danh mục phân loại hội nghị, hội thảo

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenPhanLoai** | VARCHAR(100) | NOT NULL |  |  |

---

## [DM_PhanLoaiNhiemVuKHCN](../tables/DM_PhanLoaiNhiemVuKHCN.sql)

Lưu trữ danh mục phân loại nhiệm vụ khoa học công nghệ

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(50) | **PK** |  |  |
| 2 | **TenPhanLoaiNhiemVu** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_PhanLoaiThu](../tables/DM_PhanLoaiThu.sql)

Lưu trữ danh mục phân loại các khoản thu

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **Ten** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_PhuongThucKhenThuong](../tables/DM_PhuongThucKhenThuong.sql)

Lưu trữ các phương thức khen thưởng

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **Ten** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_QuanHam](../tables/DM_QuanHam.sql)

Lưu trữ danh mục quân hàm

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(10) | **PK** |  |  |
| 2 | **TenQuanHam** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_QuocTich](../tables/DM_QuocTich.sql)

Lưu trữ danh mục quốc tịch

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(10) | **PK** |  |  |
| 2 | **TenNuoc** | VARCHAR(100) | NOT NULL |  |  |

---

## [DM_QuyetDinhTuChu](../tables/DM_QuyetDinhTuChu.sql)

Lưu trữ danh mục quyết định tự chủ mở ngành

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(2) | **PK** |  |  |
| 2 | **Ten** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_SangCheGiaiPhap](../tables/DM_SangCheGiaiPhap.sql)

Lưu trữ danh mục sáng chế giải pháp

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(50) | **PK** |  |  |
| 2 | **TenLoaiGiaiPhap** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_SinhVienNam](../tables/DM_SinhVienNam.sql)

Lưu trữ danh mục sinh viên theo năm học

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(2) | **PK** |  |  |
| 2 | **TenNam** | VARCHAR(50) | NOT NULL |  |  |

---

## [DM_TaiLieu](../tables/DM_TaiLieu.sql)

Lưu trữ danh mục loại tài liệu (Điện tử, Giấy)

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(50) | **PK** |  |  |
| 2 | **TenLoaiTaiLieu** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_TapChiKhoaHocQuocTe](../tables/DM_TapChiKhoaHocQuocTe.sql)

Lưu trữ danh mục tạp chí khoa học quốc tế

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(50) | **PK** |  |  |
| 2 | **TenLoaiTapChiQuocTe** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_TapChiTrongNuoc](../tables/DM_TapChiTrongNuoc.sql)

Lưu trữ danh mục tạp chí trong nước

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(50) | **PK** |  |  |
| 2 | **TenLoaiTapChiTrongNuoc** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_ThiDuaGiaiThuongKhenThuong](../tables/DM_ThiDuaGiaiThuongKhenThuong.sql)

Lưu trữ chi tiết các danh hiệu thi đua, giải thưởng, khen thưởng

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** |  |  |
| 2 | **MaLoai** | INT | NOT NULL | [`DM_LoaiThiDuaGiaiThuong(Ma)`](../tables/DM_LoaiThiDuaGiaiThuong.sql) |  |
| 3 | **Ten** | VARCHAR(500) | NOT NULL |  |  |

### Indexes

- `IX_ThiDuaGT_MaLoai` (MaLoai)

---

## [DM_TiengDanToc](../tables/DM_TiengDanToc.sql)

Lưu trữ danh mục tiếng dân tộc Việt Nam

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenTieng** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_TinhThanhPho](../tables/DM_TinhThanhPho.sql)

Lưu trữ danh mục các tỉnh/thành phố Việt Nam

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** |  |  |
| 2 | **TenTinhThanhPho** | VARCHAR(100) | NOT NULL |  |  |

---

## [DM_TinhTrangCSVC](../tables/DM_TinhTrangCSVC.sql)

Lưu trữ danh mục tình trạng cơ sở vật chất

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **Ten** | VARCHAR(255) | NOT NULL |  |  |
| 3 | **TenTiengAnh** | VARCHAR(255) |  |  |  |
| 4 | **GhiChu** | TEXT |  |  |  |

---

## [DM_TinhTrangGiaoVienHTQT](../tables/DM_TinhTrangGiaoVienHTQT.sql)

Lưu trữ danh mục tình trạng giáo viên hợp tác quốc tế

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenTinhTrang** | VARCHAR(300) | NOT NULL |  |  |

---

## [DM_TinhTrangHopDong](../tables/DM_TinhTrangHopDong.sql)

Lưu trữ danh mục tình trạng hợp đồng

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenTinhTrang** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_TinhTrangNhiemVuKHCN](../tables/DM_TinhTrangNhiemVuKHCN.sql)

Lưu trữ danh mục tình trạng nhiệm vụ khoa học công nghệ

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(50) | **PK** |  |  |
| 2 | **TenTinhTrangNhiemVu** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_TinhTrangThietBi](../tables/DM_TinhTrangThietBi.sql)

Lưu trữ danh mục tình trạng thiết bị

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(10) | **PK** |  |  |
| 2 | **Ten** | VARCHAR(100) | NOT NULL |  |  |

---

## [DM_ToChucKiemDinh](../tables/DM_ToChucKiemDinh.sql)

Lưu trữ danh mục tổ chức kiểm định

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(50) | **PK** |  |  |
| 2 | **TenToChuc** | VARCHAR(500) | NOT NULL |  |  |

---

## [DM_TonGiao](../tables/DM_TonGiao.sql)

Lưu trữ danh mục tôn giáo

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(2) | **PK** |  |  |
| 2 | **TenTonGiao** | VARCHAR(100) | NOT NULL |  |  |

---

## [DM_TrangThaiCanBo](../tables/DM_TrangThaiCanBo.sql)

Lưu trữ danh mục trạng thái làm việc của cán bộ

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenTrangThai** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_TrangThaiChuongTrinhDaoTao](../tables/DM_TrangThaiChuongTrinhDaoTao.sql)

Lưu trữ danh mục trạng thái chương trình đào tạo

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenTrangThai** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_TrangThaiDaoTao](../tables/DM_TrangThaiDaoTao.sql)

Lưu trữ danh mục trạng thái đào tạo ngành

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenTrangThai** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_TrangThaiHoatDong](../tables/DM_TrangThaiHoatDong.sql)

Lưu trữ danh mục trạng thái hoạt động của cơ sở

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenTrangThai** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_TrangThaiHoc](../tables/DM_TrangThaiHoc.sql)

Lưu trữ danh mục trạng thái học

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(2) | **PK** |  |  |
| 2 | **TenTrangThai** | VARCHAR(100) | NOT NULL |  |  |

---

## [DM_TrangThaiHopDong](../tables/DM_TrangThaiHopDong.sql)

Lưu trữ danh mục trạng thái hợp đồng

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(50) | **PK** |  |  |
| 2 | **TenTrangThaiHopDong** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_TrangThaiLamViec](../tables/DM_TrangThaiLamViec.sql)

Lưu trữ danh mục trạng thái làm việc (Đang làm việc, Miễn nhiệm)

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenTrangThai** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_TrangThaiSuDung](../tables/DM_TrangThaiSuDung.sql)

Lưu trữ danh mục trạng thái sử dụng tài sản

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **Ten** | VARCHAR(100) | NOT NULL |  |  |

---

## [DM_TrangThaiSuDungCSVC](../tables/DM_TrangThaiSuDungCSVC.sql)

Lưu trữ danh mục trạng thái sử dụng cơ sở vật chất

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **Ten** | VARCHAR(100) | NOT NULL |  |  |

---

## [DM_TrangThaiThucHienKHCN](../tables/DM_TrangThaiThucHienKHCN.sql)

Lưu trữ danh mục trạng thái thực hiện khoa học công nghệ

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(50) | **PK** |  |  |
| 2 | **TenTrangThaiThucHien** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_TrangThaiVanBan](../tables/DM_TrangThaiVanBan.sql)

Lưu trữ danh mục trạng thái văn bản

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenTrangThai** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_TrinhDoCanBo](../tables/DM_TrinhDoCanBo.sql)

Lưu trữ danh mục trình độ đào tạo của cán bộ

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(10) | **PK** |  |  |
| 2 | **TenTrinhDo** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_TrinhDoDaoTao](../tables/DM_TrinhDoDaoTao.sql)

Lưu trữ danh mục trình độ đào tạo

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenTrinhDo** | VARCHAR(50) | NOT NULL |  |  |

---

## [DM_TrinhDoLyLuanChinhTri](../tables/DM_TrinhDoLyLuanChinhTri.sql)

Lưu trữ danh mục trình độ lý luận chính trị

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(10) | **PK** |  |  |
| 2 | **TenTrinhDo** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_TrinhDoQuanLyNhaNuoc](../tables/DM_TrinhDoQuanLyNhaNuoc.sql)

Lưu trữ danh mục trình độ quản lý Nhà nước

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(10) | **PK** |  |  |
| 2 | **TenTrinhDo** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_TrinhDoTinHoc](../tables/DM_TrinhDoTinHoc.sql)

Lưu trữ danh mục trình độ tin học

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(10) | **PK** |  |  |
| 2 | **TenTrinhDo** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_TuChuMoNganh](../tables/DM_TuChuMoNganh.sql)

Lưu trữ danh mục tự chủ mở ngành đào tạo

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(2) | **PK** |  |  |
| 2 | **Ten** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_VaiTroThamGia](../tables/DM_VaiTroThamGia.sql)

Lưu trữ danh mục vai trò tham gia khoa học công nghệ

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(50) | **PK** |  |  |
| 2 | **TenVaiTro** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_VaiTroThamGiaDoanCongTac](../tables/DM_VaiTroThamGiaDoanCongTac.sql)

Lưu trữ danh mục vai trò tham gia đoàn công tác

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenVaiTro** | VARCHAR(100) | NOT NULL |  |  |

---

## [DM_ViTriLamViec](../tables/DM_ViTriLamViec.sql)

Lưu trữ danh mục vị trí làm việc của cán bộ

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **TenViTri** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_ViTriViecLam](../tables/DM_ViTriViecLam.sql)

Lưu trữ các vị trí việc làm của người học

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | INT | **PK** |  |  |
| 2 | **Ten** | VARCHAR(200) | NOT NULL |  |  |

---

## [DM_XaPhuong](../tables/DM_XaPhuong.sql)

Lưu trữ danh mục xã/phường Việt Nam

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **ID** | SERIAL | **PK** |  |  |
| 2 | **TinhThanhPhoID** | INT | NOT NULL | [`DM_TinhThanhPho(ID)`](../tables/DM_TinhThanhPho.sql) |  |
| 3 | **TenXaPhuong** | VARCHAR(100) | NOT NULL |  |  |

### Indexes

- `IX_XaPhuong_TinhThanhPhoID` (TinhThanhPhoID)

---

## [DM_XepHangQ](../tables/DM_XepHangQ.sql)

Lưu trữ danh mục xếp hạng Q cho bài báo khoa học

### Cấu trúc

| # | Cột | Kiểu | Ràng buộc | Tham chiếu | Mô tả |
|---|-----|------|-----------|------------|-------|
| 1 | **Ma** | VARCHAR(50) | **PK** |  |  |
| 2 | **TenXepHangQ** | VARCHAR(50) | NOT NULL |  |  |

---