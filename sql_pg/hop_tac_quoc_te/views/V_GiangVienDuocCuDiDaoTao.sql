-- =============================================
-- View: V_GiangVienDuocCuDiDaoTao
-- Mô tả: Hiển thị thông tin giảng viên được cử đi đào tạo
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_GiangVienDuocCuDiDaoTao AS
SELECT 
    gv.ID,
    gv.SoCCCD AS MaCanBo,
    TO_CHAR(gv.ThoiGianBatDau, 'DD/MM/YYYY') AS ThoiGianBatDau,
    TO_CHAR(gv.ThoiGianKetThuc, 'DD/MM/YYYY') AS ThoiGianKetThuc,
    httg.TenHinhThuc AS HinhThucThamGia,
    qt.TenNuoc AS QuocGiaDen,
    gv.TenCoSoGiaoDucNuocNgoai,
    tt.TenTinhTrang AS TinhTrang,
    nkp.TenNguonKinhPhi AS NguonKinhPhi
FROM GiangVienDuocCuDiDaoTao gv
INNER JOIN CanBo cb ON gv.SoCCCD = cb.SoCCCD
LEFT JOIN DM_HinhThucThamGiaGVDuocCuDiDaoTao httg ON gv.MaHinhThucThamGia = httg.Ma
LEFT JOIN DM_QuocTich qt ON gv.MaQuocGiaDen = qt.Ma
LEFT JOIN DM_TinhTrangGiaoVienHTQT tt ON gv.MaTinhTrang = tt.Ma
LEFT JOIN DM_NguonKinhPhiGiaoVienHTQT nkp ON gv.MaNguonKinhPhi = nkp.Ma;
