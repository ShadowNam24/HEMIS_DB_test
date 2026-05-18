-- =============================================
-- View: V_LuuHocSinh
-- Mô tả: Hiển thị thông tin lưu học sinh/sinh viên nước ngoài
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_LuuHocSinh AS
SELECT 
    lhs.ID,
    lhs.SoCCCD AS MaNguoiHoc,
    nkp.TenNguonKinhPhi AS NguonKinhPhi,
    llhs.TenLoai AS LoaiLuuHocSinh
FROM LuuHocSinh lhs
INNER JOIN NguoiHoc nh ON lhs.SoCCCD = nh.SoCCCD
LEFT JOIN DM_NguonKinhPhiLuuHocSinh nkp ON lhs.MaNguonKinhPhi = nkp.Ma
LEFT JOIN DM_LoaiLuuHocSinh llhs ON lhs.MaLoaiLuuHocSinh = llhs.Ma;
