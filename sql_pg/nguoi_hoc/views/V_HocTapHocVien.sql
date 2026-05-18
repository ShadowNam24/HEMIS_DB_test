-- =============================================
-- View: V_HocTapHocVien
-- Mô tả: Hiển thị thông tin học tập học viên cao học
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_HocTapHocVien AS
SELECT 
    hthv.ID,
    nh.HoVaTen,
    nh.SoCCCD,
    hthv.MaHocVien,
    dtdv.TenDoiTuong AS DoiTuongDauVao,
    svn.TenNam AS SinhVienNam,
    hthv.MaCTDT,
    lhdt.TenLoaiHinh AS LoaiHinhDaoTao,
    hthv.DaoTaoTuNam,
    hthv.DaoTaoDenNam,
    TO_CHAR(hthv.NgayNhapHoc, 'DD/MM/YYYY') AS NgayNhapHoc,
    tth.TenTrangThai AS TrangThaiHoc,
    TO_CHAR(hthv.NgayChuyenTrangThai, 'DD/MM/YYYY') AS NgayChuyenTrangThai,
    hthv.SoQDThoiHocBaoLuu,
    hthv.TenLuanVan,
    TO_CHAR(hthv.NgayBaoVeCapTruong, 'DD/MM/YYYY') AS NgayBaoVeCapTruong,
    TO_CHAR(hthv.NgayBaoVeCapCoSo, 'DD/MM/YYYY') AS NgayBaoVeCapCoSo,
    hthv.QuyChuanNHD,
    hthv.CCCDNHDChinh,
    hthv.CCCDNHDPhu,
    hthv.SoQDCongNhan,
    TO_CHAR(hthv.NgayQDCongNhan, 'DD/MM/YYYY') AS NgayQDCongNhan,
    ltn.TenLoaiTotNghiep AS LoaiTotNghiep,
    hthv.SoQDHDBVCapCS,
    TO_CHAR(hthv.NgayQDHDBVCapCS, 'DD/MM/YYYY') AS NgayQDHDBVCapCS,
    hthv.SoQDHDBVCapTruong,
    TO_CHAR(hthv.NgayQDHDBVCapTruong, 'DD/MM/YYYY') AS NgayQDHDBVCapTruong
FROM HocTapHocVien hthv
INNER JOIN NguoiHoc nh ON hthv.NguoiHocID = nh.ID
LEFT JOIN DM_DoiTuongDauVao dtdv ON hthv.MaDoiTuongDauVao = dtdv.Ma
LEFT JOIN DM_SinhVienNam svn ON hthv.MaSinhVienNam = svn.Ma
LEFT JOIN DM_LoaiHinhDaoTao lhdt ON hthv.MaLoaiHinhDaoTao = lhdt.Ma
LEFT JOIN DM_TrangThaiHoc tth ON hthv.MaTrangThaiHoc = tth.Ma
LEFT JOIN DM_LoaiTotNghiep ltn ON hthv.MaLoaiTotNghiep = ltn.Ma;
