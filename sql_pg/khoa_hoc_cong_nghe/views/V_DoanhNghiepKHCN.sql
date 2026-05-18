-- =============================================
-- View: V_DoanhNghiepKHCN
-- Mô tả: Hiển thị thông tin doanh nghiệp khoa học công nghệ
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_DoanhNghiepKHCN AS
SELECT 
    dn.ID,
    dn.MaDoanhNghiep,
    dn.TenDoanhNghiep,
    htdn.TenHinhThucDoanhNghiep AS HinhThuc,
    dn.DiaDiemThanhLap,
    dn.QuyMoDauTu,
    dn.KinhPhiGopVonTuTSTT AS KinhPhiGopVonTuTSTT,
    dn.TyLeGopVonCuaCSGDDH AS TyLeGopVonCuaCSGDDH
FROM DoanhNghiepKHCN dn
LEFT JOIN DM_HinhThucDoanhNghiepKHCN htdn ON dn.MaHinhThuc = htdn.Ma;
