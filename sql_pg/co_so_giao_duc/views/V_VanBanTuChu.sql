-- =============================================
-- View: V_VanBanTuChu
-- Mô tả: Hiển thị thông tin văn bản triển khai quyền tự chủ
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_VanBanTuChu AS
SELECT 
    vbtc.ID,
    vbtc.TenVanBan,
    lvb.TenLoaiVanBan AS LoaiVanBan,
    vbtc.NoiDungVanBan,
    vbtc.QuyetDinhBanHanh,
    vbtc.CoQuanBanHanhQuyetDinh,
    TO_CHAR(vbtc.NgayBanHanhQuyetDinh, 'DD/MM/YYYY') AS NgayBanHanhQuyetDinh,
    ttvb.TenTrangThai AS TrangThaiVanBan,
    TO_CHAR(vbtc.NgayChuyenTrangThai, 'DD/MM/YYYY') AS NgayChuyenTrangThai,
    vbtc.TuNam,
    vbtc.DenNam
FROM VanBanTuChu vbtc
LEFT JOIN DM_LoaiVanBan lvb ON vbtc.MaLoaiVanBan = lvb.Ma
LEFT JOIN DM_TrangThaiVanBan ttvb ON vbtc.MaTrangThaiVanBan = ttvb.Ma;
