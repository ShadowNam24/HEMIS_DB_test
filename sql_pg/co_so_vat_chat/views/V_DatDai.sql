-- =============================================
-- View: V_DatDai
-- Mô tả: Hiển thị thông tin đất đai
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_DatDai AS
SELECT 
    dd.ID,
    dd.MaGiayChungNhanQuyenSoHuu,
    dd.DienTichDat,
    htsd.Ten AS HinhThucSuDung,
    dd.TenNguoiSoHuu,
    dd.MinhChungQuyenSoHuu,
    mdsd.Ten AS MucDichSuDungDat,
    dd.NamBatDauSuDung,
    dd.ThoiGianSuDung,
    dd.DienTichDatDaSuDung,
    ttsd.Ten AS TinhTrangSuDung,
    dd.NgayChuyenTrangThai,
    tp.TenTinhThanhPho AS TinhThanhPho,
    xp.TenXaPhuong AS XaPhuong,
    dd.DiaChi
FROM DatDai dd
LEFT JOIN DM_HinhThucSuDung htsd ON dd.MaHinhThucSuDung = htsd.Ma
LEFT JOIN DM_MucDichSuDungDat mdsd ON dd.MaMucDichSuDungDat = mdsd.Ma
LEFT JOIN DM_TrangThaiSuDungCSVC ttsd ON dd.MaTinhTrangSuDung = ttsd.Ma
LEFT JOIN DM_TinhThanhPho tp ON dd.MaTinhThanhPho = tp.ID
LEFT JOIN DM_XaPhuong xp ON dd.MaXaPhuong = xp.ID;
