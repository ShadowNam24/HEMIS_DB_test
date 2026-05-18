-- =============================================
-- View: V_BoiDuongTapHuan
-- Mô tả: Hiển thị thông tin bồi dưỡng tập huấn
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_BoiDuongTapHuan AS
SELECT 
    bdth.ID,
    cb.Ho || ' ' || cb.Ten AS HoVaTen,
    cb.SoCCCD,
    bdth.TenKhoaBoiDuong,
    bdth.DonViToChuc,
    lbd.TenLoaiBoiDuong AS LoaiBoiDuong,
    bdth.DiaDiemToChuc,
    TO_CHAR(bdth.ThoiGianBatDau, 'DD/MM/YYYY') AS ThoiGianBatDau,
    TO_CHAR(bdth.ThoiGianKetThuc, 'DD/MM/YYYY') AS ThoiGianKetThuc,
    nkp.TenNguon AS NguonKinhPhi,
    bdth.ChungChi,
    TO_CHAR(bdth.NgayCap, 'DD/MM/YYYY') AS NgayCap
FROM BoiDuongTapHuan bdth
INNER JOIN CanBo cb ON bdth.CanBoID = cb.ID
LEFT JOIN DM_LoaiBoiDuong lbd ON bdth.MaLoaiBoiDuong = lbd.Ma
LEFT JOIN DM_NguonKinhPhi nkp ON bdth.MaNguonKinhPhi = nkp.Ma;
