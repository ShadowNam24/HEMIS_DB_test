-- =============================================
-- View: V_NganhGiangDay
-- Mô tả: Hiển thị thông tin ngành giảng dạy
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_NganhGiangDay AS
SELECT 
    ngd.ID,
    cb.Ho || ' ' || cb.Ten AS HoVaTen,
    cb.SoCCCD,
    tddt.TenTrinhDo AS TrinhDoGiangDay,
    ngd.MaNganhGiangDay AS MaNganhGiangDay,
    ndt.TenNganh AS NganhGiangDay,
    CASE WHEN ngd.LaNganhChinh = TRUE THEN 'Có' ELSE 'Không' END AS LaNganhChinh,
    ngd.DonViThinhGiang
FROM NganhGiangDay ngd
INNER JOIN CanBo cb ON ngd.CanBoID = cb.ID
LEFT JOIN DM_TrinhDoDaoTao tddt ON ngd.MaTrinhDoGiangDay = tddt.Ma
LEFT JOIN DM_NganhDaoTao ndt ON ngd.MaNganhGiangDay = ndt.Ma;
