-- =============================================
-- View: V_HoiDongKhoaHocDaoTao
-- Mô tả: Hiển thị danh sách thành viên Hội đồng khoa học đào tạo
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_HoiDongKhoaHocDaoTao AS
SELECT 
    hdkh.ID,
    hdkh.SoCCCD,
    cd.TenChucDanh AS ChucDanhHoiDong,
    hdkh.SoQuyetDinh,
    TO_CHAR(hdkh.NgayRaQuyetDinh, 'DD/MM/YYYY') AS NgayRaQuyetDinh,
    tt.TenTrangThai AS TrangThaiLamViec,
    TO_CHAR(hdkh.NgayChuyenTrangThai, 'DD/MM/YYYY') AS NgayChuyenTrangThai
FROM HoiDongKhoaHocDaoTao hdkh
LEFT JOIN CanBo cb ON hdkh.SoCCCD = cb.SoCCCD
LEFT JOIN DM_ChucDanhHoiDong cd ON hdkh.MaChucDanhHoiDong = cd.Ma
LEFT JOIN DM_TrangThaiLamViec tt ON hdkh.MaTrangThaiLamViec = tt.Ma;
