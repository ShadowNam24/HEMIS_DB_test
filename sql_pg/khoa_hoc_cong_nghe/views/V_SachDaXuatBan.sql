-- =============================================
-- View: V_SachDaXuatBan
-- Mô tả: Hiển thị thông tin sách đã xuất bản
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_SachDaXuatBan AS
SELECT 
    s.ID,
    s.MaNhiemVuKHCN,
    s.MaSach,
    s.TenSach,
    ls.TenLoaiSachTapChi AS LoaiSach,
    s.MaChuanISBN,
    s.SoTrang,
    s.NhaXuatBan,
    s.NamXuatBan,
    s.NamViet,
    dtl.TenLoaiTaiLieu AS DangTaiLieu
FROM SachDaXuatBan s
LEFT JOIN DM_LoaiSachTapChi ls ON s.MaLoaiSach = ls.Ma
LEFT JOIN DM_TaiLieu dtl ON s.MaDangTaiLieu = dtl.Ma;
