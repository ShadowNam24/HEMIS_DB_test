-- =============================================
-- View: V_PhongHocGiangDuongHoiTruong
-- Mô tả: Hiển thị thông tin phòng học, giảng đường
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_PhongHocGiangDuongHoiTruong AS
SELECT 
    ph.ID,
    ph.MaPhongHocGiangDuongHoiTruong,
    ph.TenPhongHocGiangDuongHoiTruong,
    ph.DienTich,
    htsh.Ten AS HinhThucSoHuu,
    ph.QuyMoChoNgoi,
    ttcsvc.Ten AS TinhTrangCSVC,
    plcsvc.Ten AS PhanLoai,
    lph.Ten AS LoaiPhongHoc,
    ldact.Ten AS LoaiDeAn,
    ph.NamDuaVaoSuDung,
    ttsd.Ten AS TinhTrangSuDung,
    ph.NgayChuyenTrangThai,
    ph.DiaChi
FROM PhongHocGiangDuongHoiTruong ph
LEFT JOIN DM_HinhThucSoHuu htsh ON ph.MaHinhThucSoHuu = htsh.Ma
LEFT JOIN DM_TrangThaiSuDungCSVC ttsd ON ph.MaTinhTrangSuDung = ttsd.Ma
LEFT JOIN DM_TinhTrangCSVC ttcsvc ON ph.MaTinhTrangCSVC = ttcsvc.Ma
LEFT JOIN DM_PhanLoaiCSVC plcsvc ON ph.MaPhanLoaiCSVC = plcsvc.Ma
LEFT JOIN DM_LoaiPhongHoc lph ON ph.MaLoaiPhongHoc = lph.Ma
LEFT JOIN DM_LoaiDeAnChuongTrinh ldact ON ph.MaLoaiDeAnChuongTrinh = ldact.Ma;
