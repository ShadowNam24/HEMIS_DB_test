-- =============================================
-- View: V_QuaTrinhCongTac
-- Mô tả: Hiển thị thông tin quá trình công tác
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_QuaTrinhCongTac AS
SELECT 
    qtct.ID,
    cb.Ho || ' ' || cb.Ten AS HoVaTen,
    cb.SoCCCD,
    TO_CHAR(qtct.TuThangNam, 'DD/MM/YYYY') AS TuThangNam,
    TO_CHAR(qtct.DenThangNam, 'DD/MM/YYYY') AS DenThangNam,
    cv.TenChucVu AS ChucVuCongTac,
    cdgv.TenChucDanh AS ChucDanhGiangVien,
    qtct.DonViCongTac
FROM QuaTrinhCongTac qtct
INNER JOIN CanBo cb ON qtct.CanBoID = cb.ID
LEFT JOIN DM_ChucVu cv ON qtct.MaChucVu = cv.Ma
LEFT JOIN DM_ChucDanhGiangVien cdgv ON qtct.MaChucDanhGiangVien = cdgv.Ma;
