-- =============================================
-- View: V_DonViCongTac
-- Mô tả: Hiển thị thông tin đơn vị công tác
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_DonViCongTac AS
SELECT 
    dvct.ID,
    cb.Ho || ' ' || cb.Ten AS HoVaTen,
    cb.SoCCCD,
    dvct.MaPhongBan,
    cv.TenChucVu AS ChucVuCongTac,
    htbn.TenHinhThuc AS HinhThucBoNhiem,
    dvct.SoQuyetDinh,
    TO_CHAR(dvct.NgayQuyetDinh, 'DD/MM/YYYY') AS NgayQuyetDinh,
    CASE WHEN dvct.LaDonViChinh = TRUE THEN 'Có' ELSE 'Không' END AS LaDonViChinh,
    CASE WHEN dvct.LaDonViGiangDay = TRUE THEN 'Có' ELSE 'Không' END AS LaDonViGiangDay,
    TO_CHAR(dvct.HieuLucTuNgay, 'DD/MM/YYYY') AS HieuLucTuNgay,
    TO_CHAR(dvct.HieuLucDenNgay, 'DD/MM/YYYY') AS HieuLucDenNgay
FROM DonViCongTac dvct
INNER JOIN CanBo cb ON dvct.CanBoID = cb.ID
LEFT JOIN DM_ChucVu cv ON dvct.MaChucVu = cv.Ma
LEFT JOIN DM_HinhThucBoNhiem htbn ON dvct.MaHinhThucBoNhiem = htbn.Ma;
