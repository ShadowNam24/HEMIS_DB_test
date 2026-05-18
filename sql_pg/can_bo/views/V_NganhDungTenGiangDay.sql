-- =============================================
-- View: V_NganhDungTenGiangDay
-- Mô tả: Hiển thị thông tin ngành đứng tên giảng dạy
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_NganhDungTenGiangDay AS
SELECT 
    ndtgd.ID,
    cb.Ho || ' ' || cb.Ten AS HoVaTen,
    cb.SoCCCD,
    ndtgd.MaNganhDaoTao AS NganhDaoTao,
    ndtgd.TrongSo
FROM NganhDungTenGiangDay ndtgd
INNER JOIN CanBo cb ON ndtgd.CanBoID = cb.ID;
