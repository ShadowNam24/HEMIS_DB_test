-- =============================================
-- View: V_KhoanNopNganSach
-- Mô tả: Hiển thị thông tin khoản nộp ngân sách (III. KNNS)
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_KhoanNopNganSach AS
SELECT 
    kns.ID,
    kns.MaKhoanNop,
    kns.TenKhoanNopNganSach,
    kns.SoTien,
    kns.NamTaiChinh
FROM KhoanNopNganSach kns;
