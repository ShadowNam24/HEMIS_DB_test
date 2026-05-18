-- =============================================
-- View: V_HocBong
-- Mô tả: Hiển thị thông tin học bổng
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_HocBong AS
SELECT 
    hb.ID,
    nh.SoCCCD,
    hb.TenHocBong,
    hb.DonViTaiTro,
    TO_CHAR(hb.ThoiGianTraoTang, 'DD/MM/YYYY') AS ThoiGianTraoTang,
    lhb.Ten AS LoaiHocBong,
    hb.GiaTriHocBong
FROM HocBong hb
INNER JOIN NguoiHoc nh ON hb.NguoiHocID = nh.ID
LEFT JOIN DM_LoaiHocBong lhb ON hb.MaLoaiHocBong = lhb.Ma;
