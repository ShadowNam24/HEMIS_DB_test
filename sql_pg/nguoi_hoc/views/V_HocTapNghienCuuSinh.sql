-- =============================================
-- View: V_HocTapNghienCuuSinh
-- Mô tả: Hiển thị thông tin học tập nghiên cứu sinh
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_HocTapNghienCuuSinh AS
SELECT 
    htncs.ID,
    nh.HoVaTen,
    nh.SoCCCD,
    htncs.MaHocVienNCS,
    dtdv.TenDoiTuong AS DoiTuongDauVao,
    svn.TenNam AS SinhVienNam,
    htncs.MaCTDT,
    lhdt.TenLoaiHinh AS LoaiHinhDaoTao,
    htncs.DaoTaoTuNam,
    htncs.DaoTaoDenNam,
    TO_CHAR(htncs.NgayNhapHoc, 'DD/MM/YYYY') AS NgayNhapHoc,
    tth.TenTrangThai AS TrangThaiHoc,
    TO_CHAR(htncs.NgayChuyenTrangThai, 'DD/MM/YYYY') AS NgayChuyenTrangThai,
    htncs.SoQDThoiHocBaoLuu,
    htncs.TenLuanVan,
    TO_CHAR(htncs.NgayBaoVeCapTruong, 'DD/MM/YYYY') AS NgayBaoVeCapTruong,
    TO_CHAR(htncs.NgayBaoVeCapCoSo, 'DD/MM/YYYY') AS NgayBaoVeCapCoSo,
    htncs.QuyChuanNHD,
    htncs.CCCDNHDChinh,
    htncs.CCCDNHDPhu,
    htncs.SoQDCongNhan,
    TO_CHAR(htncs.NgayQDCongNhan, 'DD/MM/YYYY') AS NgayQDCongNhan,
    ltn.TenLoaiTotNghiep AS LoaiTotNghiep,
    htncs.SoQDHDBVCapCS,
    TO_CHAR(htncs.NgayQDHDBVCapCS, 'DD/MM/YYYY') AS NgayQDHDBVCapCS,
    htncs.SoQDHDBVCapTruong,
    TO_CHAR(htncs.NgayQDHDBVCapTruong, 'DD/MM/YYYY') AS NgayQDHDBVCapTruong
FROM HocTapNghienCuuSinh htncs
INNER JOIN NguoiHoc nh ON htncs.NguoiHocID = nh.ID
LEFT JOIN DM_DoiTuongDauVao dtdv ON htncs.MaDoiTuongDauVao = dtdv.Ma
LEFT JOIN DM_SinhVienNam svn ON htncs.MaSinhVienNam = svn.Ma
LEFT JOIN DM_LoaiHinhDaoTao lhdt ON htncs.MaLoaiHinhDaoTao = lhdt.Ma
LEFT JOIN DM_TrangThaiHoc tth ON htncs.MaTrangThaiHoc = tth.Ma
LEFT JOIN DM_LoaiTotNghiep ltn ON htncs.MaLoaiTotNghiep = ltn.Ma;
