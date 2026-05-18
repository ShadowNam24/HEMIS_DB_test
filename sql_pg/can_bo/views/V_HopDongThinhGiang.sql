-- =============================================
-- View: V_HopDongThinhGiang
-- Mô tả: Hiển thị thông tin hợp đồng thỉnh giảng
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_HopDongThinhGiang AS
SELECT 
    hdtg.ID,
    cb.Ho || ' ' || cb.Ten AS HoVaTen,
    cb.SoCCCD,
    hdtg.MaHopDongThinhGiang,
    hdtg.SoSoLaoDong,
    TO_CHAR(hdtg.NgayCapSoLaoDong, 'DD/MM/YYYY') AS NgayCapSoLaoDong,
    hdtg.NoiCapSoLaoDong,
    TO_CHAR(hdtg.HieuLucTuNgay, 'DD/MM/YYYY') AS HieuLucTuNgay,
    TO_CHAR(hdtg.HieuLucDenNgay, 'DD/MM/YYYY') AS HieuLucDenNgay,
    tthd.TenTinhTrang AS TinhTrangHopDong,
    hdtg.TyLeThoiGianGiangDay
FROM HopDongThinhGiang hdtg
INNER JOIN CanBo cb ON hdtg.CanBoID = cb.ID
LEFT JOIN DM_TinhTrangHopDong tthd ON hdtg.MaTinhTrangHopDong = tthd.Ma;
