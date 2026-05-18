-- =============================================
-- View: V_ThuVienTrungTamHocLieu
-- Mô tả: Hiển thị thông tin thư viện trung tâm học liệu
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_ThuVienTrungTamHocLieu AS
SELECT 
    tv.ID,
    tv.MaThuvienVaTrungTamHocLieu,
    tv.TenThuvienVaTrungTamHocLieu,
    tv.NamDuaVaoSuDung,
    tv.DienTich,
    tv.DienTichPhongDoc,
    tv.SoPhongDoc,
    tv.SoLuongMayTinh,
    tv.SoLuongChoNgoiDocSach,
    tv.SoLuongSach,
    tv.SoLuongTapChi,
    tv.SoLuongSachDienTu,
    tv.SoLuongTapChiDienTu,
    tv.SoLuongThuVienLienKetTrongNuoc,
    tv.SoLuongThuVienDienTuLienKetNuocNgoai,
    ttcsvc.Ten AS TinhTrangCSVC,
    htsh.Ten AS HinhThucSoHuu,
    tv.SoLuongDauSach,
    tv.SoLuongDauTapChi,
    tv.SoLuongDauSachDienTu,
    tv.SoLuongDauTapChiDienTu,
    ttsd.Ten AS TinhTrangSuDung,
    tv.NgayChuyenTrangThai,
    tv.SoDauSachDienTuCoTruyCapTrucTuyen,
    tv.SoDauSachCoBanIn,
    tv.SoBanSachInCoTheMuonTrucTiep,
    tv.DiaChi
FROM ThuVienTrungTamHocLieu tv
LEFT JOIN DM_TrangThaiSuDungCSVC ttsd ON tv.MaTinhTrangSuDung = ttsd.Ma
LEFT JOIN DM_TinhTrangCSVC ttcsvc ON tv.MaTinhTrangCSVC = ttcsvc.Ma
LEFT JOIN DM_HinhThucSoHuu htsh ON tv.MaHinhThucSoHuu = htsh.Ma;
