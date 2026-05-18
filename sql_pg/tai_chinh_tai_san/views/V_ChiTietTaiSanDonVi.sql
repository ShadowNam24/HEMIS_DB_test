-- =============================================
-- View: V_ChiTietTaiSanDonVi
-- Mô tả: Hiển thị chi tiết tài sản đơn vị (VI. CTTSDV)
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_ChiTietTaiSanDonVi AS
SELECT 
    cttsdv.ID,
    cttsdv.MaLoaiTaiSan,
    cttsdv.MaTaiSan,
    cttsdv.TenTaiSan,
    cttsdv.NguyenGia,
    ttthb.Ten AS TinhTrang,
    csh.Ten AS ChuSoHuu,
    ttsd.Ten AS TrangThaiSuDung
FROM ChiTietTaiSanDonVi cttsdv
LEFT JOIN DM_TinhTrangThietBi ttthb ON cttsdv.MaTinhTrang = ttthb.Ma
LEFT JOIN DM_ChuSoHuu csh ON cttsdv.MaChuSoHuu = csh.Ma
LEFT JOIN DM_TrangThaiSuDung ttsd ON cttsdv.MaTrangThaiSuDung = ttsd.Ma;
