-- =============================================
-- View: V_LinhVucNghienCuuCanBo
-- Mô tả: Hiển thị thông tin lĩnh vực nghiên cứu
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_LinhVucNghienCuuCanBo AS
SELECT 
    lvnc.ID,
    cb.Ho || ' ' || cb.Ten AS HoVaTen,
    cb.SoCCCD,
    lv.TenLinhVuc AS LinhVucNghienCuu,
    CASE WHEN lvnc.LaLinhVucChuyenSau = TRUE THEN 'Có' ELSE 'Không' END AS LaLinhVucChuyenSau,
    lvnc.SoNamNghienCuu
FROM LinhVucNghienCuuCanBo lvnc
INNER JOIN CanBo cb ON lvnc.CanBoID = cb.ID
LEFT JOIN DM_LinhVucNghienCuu lv ON lvnc.MaLinhVucNghienCuu = lv.Ma;
