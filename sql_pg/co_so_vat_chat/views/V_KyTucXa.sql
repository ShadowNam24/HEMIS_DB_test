-- =============================================
-- View: V_KyTucXa
-- Mô tả: Hiển thị thông tin kí túc xá
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_KyTucXa AS
SELECT 
    ktx.ID,
    ktx.MaKyTucXa,
    htsh.Ten AS HinhThucSoHuu,
    ktx.TongSoChoO,
    ktx.TongDienTich,
    ttcsvc.Ten AS TinhTrangCSVC,
    ktx.SoPhongO AS SoPhongOChoSinhVien,
    ktx.NamDuaVaoSuDung,
    ttsd.Ten AS TinhTrangSuDung,
    ktx.NgayChuyenTrangThai,
    ktx.DiaChi
FROM KyTucXa ktx
LEFT JOIN DM_HinhThucSoHuu htsh ON ktx.MaHinhThucSoHuu = htsh.Ma
LEFT JOIN DM_TrangThaiSuDungCSVC ttsd ON ktx.MaTinhTrangSuDung = ttsd.Ma
LEFT JOIN DM_TinhTrangCSVC ttcsvc ON ktx.MaTinhTrangCSVC = ttcsvc.Ma;
