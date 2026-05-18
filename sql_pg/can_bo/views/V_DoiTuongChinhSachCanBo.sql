-- =============================================
-- View: V_DoiTuongChinhSachCanBo
-- Mô tả: Hiển thị thông tin đối tượng chính sách
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_DoiTuongChinhSachCanBo AS
SELECT 
    dtcs.ID,
    cb.Ho || ' ' || cb.Ten AS HoVaTen,
    cb.SoCCCD,
    dtcs_dm.TenDoiTuong AS DoiTuongChinhSach,
    TO_CHAR(dtcs.TuNgay, 'DD/MM/YYYY') AS TuNgay,
    TO_CHAR(dtcs.DenNgay, 'DD/MM/YYYY') AS DenNgay
FROM DoiTuongChinhSachCanBo dtcs
INNER JOIN CanBo cb ON dtcs.CanBoID = cb.ID
LEFT JOIN DM_DoiTuongChinhSach dtcs_dm ON dtcs.MaDoiTuongChinhSach = dtcs_dm.Ma;
