-- =============================================
-- View: V_BanKiemSoat
-- Mô tả: Hiển thị danh sách thành viên Ban kiểm soát
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_BanKiemSoat AS
SELECT 
    bks.ID,
    bks.SoCCCD,
    cd.TenChucDanh AS ChucDanhHoiDong,
    bks.SoQuyetDinh,
    TO_CHAR(bks.NgayRaQuyetDinh, 'DD/MM/YYYY') AS NgayRaQuyetDinh,
    tt.TenTrangThai AS TrangThaiLamViec,
    TO_CHAR(bks.NgayChuyenTrangThai, 'DD/MM/YYYY') AS NgayChuyenTrangThai
FROM BanKiemSoat bks
LEFT JOIN CanBo cb ON bks.SoCCCD = cb.SoCCCD
LEFT JOIN DM_ChucDanhHoiDong cd ON bks.MaChucDanhHoiDong = cd.Ma
LEFT JOIN DM_TrangThaiLamViec tt ON bks.MaTrangThaiLamViec = tt.Ma;
