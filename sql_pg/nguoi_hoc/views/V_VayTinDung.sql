-- =============================================
-- View: V_VayTinDung
-- Mô tả: Hiển thị thông tin vay tín dụng
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_VayTinDung AS
SELECT 
    vtd.ID,
    nh.SoCCCD,
    vtd.SoTienDuocVay,
    vtd.TenToChucTinDung,
    TO_CHAR(vtd.NgayVay, 'DD/MM/YYYY') AS NgayVay,
    vtd.DiaChi,
    vtd.ThoiHanVay,
    lc.Ten AS TinhTrangVay
FROM VayTinDung vtd
INNER JOIN NguoiHoc nh ON vtd.NguoiHocID = nh.ID
LEFT JOIN DM_LuaChon lc ON vtd.MaTinhTrangVay = lc.Ma;
