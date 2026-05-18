-- =============================================
-- View: V_HoiDongTruong
-- Mô tả: Hiển thị danh sách thành viên Hội đồng trường
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_HoiDongTruong AS
SELECT 
    hdt.ID,
    hdt.SoCCCD,
    cd.TenChucDanh AS ChucDanhHoiDong,
    hdt.SoQuyetDinh,
    TO_CHAR(hdt.NgayRaQuyetDinh, 'DD/MM/YYYY') AS NgayRaQuyetDinh,
    hdt.DonViKyQuyetDinh,
    tt.TenTrangThai AS TrangThaiLamViec,
    TO_CHAR(hdt.NgayChuyenTrangThai, 'DD/MM/YYYY') AS NgayChuyenTrangThai,
    hdt.FileMinhChung,
    hdt.ThoiHanChucDanh
FROM HoiDongTruong hdt
LEFT JOIN CanBo cb ON hdt.SoCCCD = cb.SoCCCD
LEFT JOIN DM_ChucDanhHoiDong cd ON hdt.MaChucDanhHoiDong = cd.Ma
LEFT JOIN DM_TrangThaiLamViec tt ON hdt.MaTrangThaiLamViec = tt.Ma;
