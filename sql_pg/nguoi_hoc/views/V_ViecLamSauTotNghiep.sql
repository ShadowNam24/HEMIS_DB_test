-- =============================================
-- View: V_ViecLamSauTotNghiep
-- Mô tả: Hiển thị thông tin việc làm sau tốt nghiệp
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_ViecLamSauTotNghiep AS
SELECT 
    vl.ID,
    nh.SoCCCD,
    vl.TenDonViCapBang,
    vl.DonViTuyenDung,
    httd.Ten AS HinhThucTuyenDung,
    TO_CHAR(vl.ThoiGianTuyenDung, 'DD/MM/YYYY') AS ThoiGianTuyenDung,
    vtvl.Ten AS ViTriViecLam,
    vl.MucLuongKhoiDiem
FROM ViecLamSauTotNghiep vl
INNER JOIN NguoiHoc nh ON vl.NguoiHocID = nh.ID
LEFT JOIN DM_HinhThucTuyenDung httd ON vl.MaHinhThucTuyenDung = httd.Ma
LEFT JOIN DM_ViTriViecLam vtvl ON vl.MaViTriViecLam = vtvl.Ma;
