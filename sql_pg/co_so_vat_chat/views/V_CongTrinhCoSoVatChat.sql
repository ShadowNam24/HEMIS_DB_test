-- =============================================
-- View: V_CongTrinhCoSoVatChat
-- Mô tả: Hiển thị thông tin công trình cơ sở vật chất
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_CongTrinhCoSoVatChat AS
SELECT 
    ct.ID,
    ct.MaCongTrinh,
    ct.TenCongTrinh,
    lct.Ten AS LoaiCongTrinh,
    mdsd.Ten AS MucDichSuDung,
    ct.DoiTuongSuDung,
    ct.DienTichSanXayDung,
    ct.VonBanDau,
    ct.VonDauTu,
    ttcsvc.Ten AS TinhTrangCSVC,
    htsh.Ten AS HinhThucSoHuu,
    lc.Ten AS TenCongTrinhTrongNha,
    ct.SoPhongOCongVuChoCBGD,
    ct.SoChoOChoCBGD,
    ct.NamDuaVaoSuDung,
    ttsd.Ten AS TinhTrangSuDung,
    ct.NgayChuyenTrangThai,
    ct.DiaChi
FROM CongTrinhCoSoVatChat ct
LEFT JOIN DM_LoaiCongTrinhCSVC lct ON ct.MaLoaiCongTrinhCSVC = lct.Ma
LEFT JOIN DM_MucDichSuDungCSVC mdsd ON ct.MaMucDichSuDungCSVC = mdsd.Ma
LEFT JOIN DM_TrangThaiSuDungCSVC ttsd ON ct.MaTinhTrangSuDung = ttsd.Ma
LEFT JOIN DM_TinhTrangCSVC ttcsvc ON ct.MaTinhTrangCSVC = ttcsvc.Ma
LEFT JOIN DM_HinhThucSoHuu htsh ON ct.MaHinhThucSoHuu = htsh.Ma
LEFT JOIN DM_LuaChon lc ON ct.MaLuaChon_CongTrinhTrongNha = lc.Ma;
