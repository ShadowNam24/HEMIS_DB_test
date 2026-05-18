-- =============================================
-- View: V_GiangVienNuocNgoai
-- Mô tả: Hiển thị thông tin giảng viên nước ngoài
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_GiangVienNuocNgoai AS
SELECT 
    gvnn.ID,
    cb.Ho || ' ' || cb.Ten AS HoVaTen,
    cb.SoCCCD,
    gvnn.CoQuanChuQuanNuocNgoai,
    ndhd.TenNoiDung AS NoiDungHoatDongTaiVN
FROM GiangVienNuocNgoai gvnn
INNER JOIN CanBo cb ON gvnn.CanBoID = cb.ID
LEFT JOIN DM_NoiDungHoatDongTaiVN ndhd ON gvnn.MaNoiDungHoatDongTaiVN = ndhd.Ma;
