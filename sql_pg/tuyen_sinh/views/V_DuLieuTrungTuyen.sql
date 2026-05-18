-- =============================================
-- View: V_DuLieuTrungTuyen
-- Mô tả: Hiển thị thông tin dữ liệu trúng tuyển
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_DuLieuTrungTuyen AS
SELECT 
    dltt.ID,
    dltt.SoCCCD,
    dltt.HoVaTen,
    dltt.MaTuyenSinh,
    dltt.MaChuongTrinhDaoTao,
    dltt.KhoaDaoTaoTrungTuyen,
    dtdv.TenDoiTuong AS DoiTuongTuyenSinh,
    htts.TenHinhThuc AS HinhThucTuyenSinh,
    dtut.TenDoiTuong AS DoiTuongUuTien,
    kvts.TenKhuVuc AS KhuVucTuyenSinh,
    dltt.TruongTHPT,
    dltt.ToHopMonTrungTuyen,
    dltt.DiemMon1,
    dltt.DiemMon2,
    dltt.DiemMon3,
    dltt.DiemUuTien,
    dltt.TongDiemXetTuyen,
    dltt.SoQuyetDinhTrungTuyen,
    TO_CHAR(dltt.NgayBanHanhQDTrungTuyen, 'DD/MM/YYYY') AS NgayBanHanhQDTrungTuyen,
    dltt.MaCTDTTotNghiepDaiHoc,
    dltt.MaNganhTotNghiepDaiHoc AS NganhTotNghiepDaiHoc,
    dltt.MaCTDTTotNghiepThacSi,
    dltt.MaNganhTotNghiepThacSi AS NganhTotNghiepThacSi
FROM DuLieuTrungTuyen dltt
LEFT JOIN DM_DoiTuongDauVao dtdv ON dltt.MaDoiTuongTuyenSinh = dtdv.Ma
LEFT JOIN DM_HinhThucTuyenSinh htts ON dltt.MaHinhThucTuyenSinh = htts.Ma
LEFT JOIN DM_DoiTuongUuTien dtut ON dltt.MaDoiTuongUuTien = dtut.Ma
LEFT JOIN DM_KhuVucTuyenSinh kvts ON dltt.MaKhuVucTuyenSinh = kvts.Ma;
