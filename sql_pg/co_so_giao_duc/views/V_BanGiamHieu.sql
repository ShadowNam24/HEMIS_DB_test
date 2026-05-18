-- =============================================
-- View: V_BanGiamHieu
-- Mô tả: Hiển thị danh sách thành viên Ban giám hiệu
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_BanGiamHieu AS
SELECT 
    bgh.ID,
    bgh.SoCCCD,
    cv.TenChucVu AS ChucVu,
    bgh.SoQuyetDinhThanhLap,
    TO_CHAR(bgh.NgayRaQuyetDinh, 'DD/MM/YYYY') AS NgayRaQuyetDinh,
    tt.TenTrangThai AS TrangThaiLamViec,
    TO_CHAR(bgh.NgayChuyenTrangThai, 'DD/MM/YYYY') AS NgayChuyenTrangThai,
    bgh.NoiBanHanhQuyetDinh,
    bgh.ThoiHanChucVu
FROM BanGiamHieu bgh
LEFT JOIN CanBo cb ON bgh.SoCCCD = cb.SoCCCD
LEFT JOIN DM_ChucVuCoQuanCongTac cv ON bgh.MaChucVu = cv.Ma
LEFT JOIN DM_TrangThaiLamViec tt ON bgh.MaTrangThaiLamViec = tt.Ma;
