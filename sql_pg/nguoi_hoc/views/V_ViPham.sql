-- =============================================
-- View: V_ViPham
-- Mô tả: Hiển thị thông tin vi phạm
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_ViPham AS
SELECT 
    vp.ID,
    nh.SoCCCD,
    TO_CHAR(vp.ThoiGianViPham, 'DD/MM/YYYY') AS ThoiGianViPham,
    vp.NoiDungViPham,
    vp.HinhThucXuLy,
    lvp.Ten AS LoaiViPham
FROM ViPham vp
INNER JOIN NguoiHoc nh ON vp.NguoiHocID = nh.ID
LEFT JOIN DM_LoaiViPham lvp ON vp.MaLoaiViPham = lvp.Ma;
