-- =============================================
-- View: V_HoiThaoHoiNghi
-- Mô tả: Hiển thị thông tin hội thảo/hội nghị
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_HoiThaoHoiNghi AS
SELECT 
    ht.ID,
    ht.MaHoiThaoHoiNghi,
    ht.TenHoiNghiHoiThao,
    ht.CoQuanCapPhep,
    ht.MucTieu,
    ht.NoiDung,
    ht.SoLuongDaiBieu,
    ht.SoLuongDaiBieuQuocTe,
    TO_CHAR(ht.ThoiGianToChuc, 'DD/MM/YYYY') AS ThoiGianToChuc,
    ht.DiaDiemToChuc,
    nkp.TenNguonKinhPhi AS NguonKinhPhi,
    ht.DonViChuTri
FROM HoiThaoHoiNghi ht
LEFT JOIN DM_NguonKinhPhiHTQT nkp ON ht.MaNguonKinhPhi = nkp.Ma;
