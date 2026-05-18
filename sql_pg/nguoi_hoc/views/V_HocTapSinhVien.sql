-- =============================================
-- View: V_HocTapSinhVien
-- Mô tả: Hiển thị thông tin học tập sinh viên
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_HocTapSinhVien AS
SELECT 
    htsv.ID,
    nh.HoVaTen,
    nh.SoCCCD,
    htsv.MaSinhVien,
    dtdv.TenDoiTuong AS DoiTuongDauVao,
    htsv.SoQDTrungTuyen,
    TO_CHAR(htsv.NgayKyQDTrungTuyen, 'DD/MM/YYYY') AS NgayKyQDTrungTuyen,
    svn.TenNam AS SinhVienNam,
    htsv.KetQuaTuyenSinh,
    htsv.MaCTDT,
    lhdt.TenLoaiHinh AS LoaiHinhDaoTao,
    htsv.DaoTaoTuNam,
    htsv.DaoTaoDenNam,
    htsv.Khoa,
    htsv.LopSinhHoat,
    lcb.Ten AS BangTNLienThong,
    lont.Ten AS ONoiTru,
    TO_CHAR(htsv.NgayNhapHoc, 'DD/MM/YYYY') AS NgayNhapHoc,
    tth.TenTrangThai AS TrangThaiHoc,
    TO_CHAR(htsv.NgayChuyenTrangThai, 'DD/MM/YYYY') AS NgayChuyenTrangThai,
    htsv.SoQDThoiHocBaoLuu,
    TO_CHAR(htsv.ThoiGianTotNghiep, 'DD/MM/YYYY') AS ThoiGianTotNghiep,
    ltn.TenLoaiTotNghiep AS LoaiTotNghiep,
    htsv.SoQDTotNghiep,
    TO_CHAR(htsv.NgayQDCongNhanTN, 'DD/MM/YYYY') AS NgayQDCongNhanTN
FROM HocTapSinhVien htsv
INNER JOIN NguoiHoc nh ON htsv.NguoiHocID = nh.ID
LEFT JOIN DM_DoiTuongDauVao dtdv ON htsv.MaDoiTuongDauVao = dtdv.Ma
LEFT JOIN DM_SinhVienNam svn ON htsv.MaSinhVienNam = svn.Ma
LEFT JOIN DM_LoaiHinhDaoTao lhdt ON htsv.MaLoaiHinhDaoTao = lhdt.Ma
LEFT JOIN DM_TrangThaiHoc tth ON htsv.MaTrangThaiHoc = tth.Ma
LEFT JOIN DM_LoaiTotNghiep ltn ON htsv.MaLoaiTotNghiep = ltn.Ma
LEFT JOIN DM_LuaChon lcb ON htsv.BangTNLienThong = lcb.Ma
LEFT JOIN DM_LuaChon lont ON htsv.ONoiTru = lont.Ma;
