-- =============================================
-- View: V_ChuongTrinhDaoTao
-- Mô tả: Hiển thị thông tin chương trình đào tạo (Section I)
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_ChuongTrinhDaoTao AS
SELECT 
    ctdt.ID,
    ctdt.MaNganhDaoTao,
    ctdt.MaChuongTrinhDaoTao,
    ctdt.TenChuongTrinh,
    ctdt.TenChuongTrinhTiengAnh,
    ctdt.NamBatDauTuyenSinh,
    ctdt.TenCoSoDaoTaoNuocNgoai,
    lctdt.TenLoaiHinh AS LoaiChuongTrinhDaoTao,
    htdt.TenHinhThuc AS HinhThucDaoTao,
    lclkdt.TenLoai AS LoaiChuongTrinhLienKetDaoTao,
    ctdt.DiaDiemDaoTao,
    hcdt.TenHocChe AS HocCheDaoTao,
    qt.TenNuoc AS QuocGiaTruSoChinh,
    TO_CHAR(ctdt.NgayBanHanhChuanDauRa, 'DD/MM/YYYY') AS NgayBanHanhChuanDauRa,
    tddt.TenTrinhDo AS TrinhDoDaoTao,
    ctdt.ThoiGianDaoTaoChuan,
    ctdt.ChuanDauRa,
    dvcb.TenDonVi AS DonViCapBang,
    ctdt.CacLoaiChungChiChapThuan,
    ctdt.DonViThucHienChuongTrinh,
    ttct.TenTrangThai AS TrangThaiChuongTrinh,
    ctdt.ChuanDauRaNgoaiNgu,
    ctdt.ChuanDauRaTinHoc,
    ctdt.HocPhiTaiVietNam,
    ctdt.HocPhiTaiNuocNgoai
FROM ChuongTrinhDaoTao ctdt
LEFT JOIN DM_LoaiChuongTrinhDaoTao lctdt ON ctdt.MaLoaiChuongTrinhDaoTao = lctdt.Ma
LEFT JOIN DM_HinhThucDaoTao htdt ON ctdt.MaHinhThucDaoTao = htdt.Ma
LEFT JOIN DM_LoaiChuongTrinhLienKetDaoTao lclkdt ON ctdt.MaLoaiChuongTrinhLienKetDaoTao = lclkdt.Ma
LEFT JOIN DM_HocCheDaoTao hcdt ON ctdt.MaHocCheDaoTao = hcdt.Ma
LEFT JOIN DM_QuocTich qt ON ctdt.MaQuocGiaTruSoChinh = qt.Ma
LEFT JOIN DM_TrinhDoDaoTao tddt ON ctdt.MaTrinhDoDaoTao = tddt.Ma
LEFT JOIN DM_DonViCapBang dvcb ON ctdt.MaDonViCapBang = dvcb.Ma
LEFT JOIN DM_TrangThaiChuongTrinhDaoTao ttct ON ctdt.MaTrangThaiChuongTrinh = ttct.Ma;
