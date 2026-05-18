-- =============================================
-- View: V_HuongDanHocVien
-- Mô tả: Hiển thị thông tin hướng dẫn SV/HV/NCS
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_HuongDanHocVien AS
SELECT 
    hdhv.ID,
    cb.Ho || ' ' || cb.Ten AS HoVaTen,
    cb.SoCCCD,
    hdhv.CCCDNguoiHoc,
    hdhv.TrachNhiemHuongDan,
    TO_CHAR(hdhv.ThoiGianBatDau, 'DD/MM/YYYY') AS ThoiGianBatDau,
    TO_CHAR(hdhv.ThoiGianKetThuc, 'DD/MM/YYYY') AS ThoiGianKetThuc
FROM HuongDanHocVien hdhv
INNER JOIN CanBo cb ON hdhv.CanBoID = cb.ID;
