-- =============================================
-- View: V_ToaNha
-- Mô tả: Hiển thị danh sách tòa nhà
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_ToaNha AS
SELECT 
    tn.ID,
    tn.MaToaNha,
    tn.TenToaNha,
    tn.DienTichXayDung,
    tn.TongDienTichSanXayDung,
    tn.SoTang,
    tn.NamDuaVaoSuDung,
    htsh.Ten AS HinhThucSoHuu,
    tn.DiaChi,
    ttsd.Ten AS TinhTrangSuDung,
    tn.NgayChuyenTrangThai
FROM ToaNha tn
LEFT JOIN DM_HinhThucSoHuu htsh ON tn.MaHinhThucSoHuu = htsh.Ma
LEFT JOIN DM_TrangThaiSuDungCSVC ttsd ON tn.MaTinhTrangSuDung = ttsd.Ma;
