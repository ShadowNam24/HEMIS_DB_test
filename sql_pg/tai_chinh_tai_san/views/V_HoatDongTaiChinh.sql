-- =============================================
-- View: V_HoatDongTaiChinh
-- Mô tả: Hiển thị thông tin hoạt động tài chính (VII. HĐTC)
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_HoatDongTaiChinh AS
SELECT 
    hdtc.ID,
    dmhdtc.Ten AS HoatDongTaiChinh,
    hdtc.NamTaiChinh,
    hdtc.KinhPhi,
    hdtc.NoiDung
FROM HoatDongTaiChinh hdtc
LEFT JOIN DM_HoatDongTaiChinh dmhdtc ON hdtc.MaHoatDongTaiChinh = dmhdtc.Ma;
