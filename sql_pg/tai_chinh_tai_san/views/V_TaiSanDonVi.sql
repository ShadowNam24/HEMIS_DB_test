-- =============================================
-- View: V_TaiSanDonVi
-- Mô tả: Hiển thị thông tin tài sản đơn vị (V. TSDV)
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_TaiSanDonVi AS
SELECT 
    tsdv.ID,
    tsdv.MaLoaiTaiSan,
    tsdv.TenLoaiTaiSan,
    tsdv.MoTa,
    tsdv.NamTaiChinh
FROM TaiSanDonVi tsdv;
