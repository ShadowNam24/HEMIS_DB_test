-- =============================================
-- View: V_KhoanTrichLapQuy
-- Mô tả: Hiển thị thông tin khoản trích lập quỹ (IV. KCL)
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_KhoanTrichLapQuy AS
SELECT 
    ktlq.ID,
    ktlq.MaKhoanTrichLap,
    ktlq.TenKhoanTrichLapQuy,
    ktlq.NamTaiChinh,
    ktlq.SoTien
FROM KhoanTrichLapQuy ktlq;
