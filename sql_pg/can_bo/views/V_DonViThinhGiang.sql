-- =============================================
-- View: V_DonViThinhGiang
-- Mô tả: Hiển thị thông tin đơn vị thỉnh giảng
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_DonViThinhGiang AS
SELECT 
    dvtg.ID,
    cb.Ho || ' ' || cb.Ten AS HoVaTen,
    cb.SoCCCD,
    dvtg.TenDonViThinhGiang,
    dvtg.SoHopDongThinhGiang,
    TO_CHAR(dvtg.ThoiGianBatDau, 'DD/MM/YYYY') AS ThoiGianBatDau,
    TO_CHAR(dvtg.ThoiGianKetThuc, 'DD/MM/YYYY') AS ThoiGianKetThuc,
    dvtg.ThamNienGiangDay
FROM DonViThinhGiang dvtg
INNER JOIN CanBo cb ON dvtg.CanBoID = cb.ID;
