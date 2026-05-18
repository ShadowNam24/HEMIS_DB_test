-- =============================================
-- View: V_CoCauToChuc
-- Mô tả: Hiển thị thông tin cơ cấu tổ chức phòng ban
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_CoCauToChuc AS
SELECT 
    cctc.ID,
    cctc.MaPhongBan,
    lpb.TenLoaiPhongBan AS LoaiPhongBan,
    cctc.MaPhongBanCha,
    cctc.TenPhongBan,
    cctc.SoQuyetDinhThanhLap,
    TO_CHAR(cctc.NgayRaQuyetDinh, 'DD/MM/YYYY') AS NgayRaQuyetDinh,
    tthd.TenTrangThai AS TrangThaiHoatDong,
    cctc.MaDinhDanhDienTu
FROM CoCauToChuc cctc
LEFT JOIN DM_LoaiPhongBan lpb ON cctc.MaLoaiPhongBan = lpb.Ma
LEFT JOIN DM_TrangThaiHoatDong tthd ON cctc.MaTrangThaiHoatDong = tthd.Ma;
