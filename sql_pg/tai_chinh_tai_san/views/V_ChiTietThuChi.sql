-- =============================================
-- View: V_ChiTietThuChi
-- Mô tả: Hiển thị chi tiết khoản thu chi (II. CTTHUCHI)
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_ChiTietThuChi AS
SELECT 
    cttc.ID,
    cttc.MaLoaiThuChi,
    cttc.TenKhoanThuChi,
    cttc.NamTaiChinh,
    cttc.SoTien
FROM ChiTietThuChi cttc;
