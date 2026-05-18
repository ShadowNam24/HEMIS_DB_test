-- =============================================
-- View: V_GiangVienDuocCuDiGiangDayNCKH
-- Mô tả: Hiển thị thông tin giảng viên được cử đi giảng dạy/NCKH
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_GiangVienDuocCuDiGiangDayNCKH AS
SELECT 
    gv.ID,
    gv.SoCCCD AS MaCanBo,
    httg.TenHinhThuc AS HinhThucThamGia,
    qt.TenNuoc AS QuocGiaDen,
    gv.TenCoSoGiaoDucNuocNgoai,
    TO_CHAR(gv.ThoiGianBatDau, 'DD/MM/YYYY') AS ThoiGianBatDau,
    TO_CHAR(gv.ThoiGianKetThuc, 'DD/MM/YYYY') AS ThoiGianKetThuc
FROM GiangVienDuocCuDiGiangDayNCKH gv
INNER JOIN CanBo cb ON gv.SoCCCD = cb.SoCCCD
LEFT JOIN DM_HinhThucThamGiaGVDuocCuDiDaoTao httg ON gv.MaHinhThucThamGia = httg.Ma
LEFT JOIN DM_QuocTich qt ON gv.MaQuocGiaDen = qt.Ma;
