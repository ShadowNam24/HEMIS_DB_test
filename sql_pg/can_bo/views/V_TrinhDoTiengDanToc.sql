-- =============================================
-- View: V_TrinhDoTiengDanToc
-- Mô tả: Hiển thị thông tin trình độ tiếng dân tộc
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_TrinhDoTiengDanToc AS
SELECT 
    tdtdt.ID,
    cb.Ho || ' ' || cb.Ten AS HoVaTen,
    cb.SoCCCD,
    tdt.TenTieng AS TiengDanToc,
    knlnn.TenBac AS KhungTrinhDo
FROM TrinhDoTiengDanToc tdtdt
INNER JOIN CanBo cb ON tdtdt.CanBoID = cb.ID
LEFT JOIN DM_TiengDanToc tdt ON tdtdt.MaTiengDanToc = tdt.Ma
LEFT JOIN DM_KhungNangLucNgoaiNgu knlnn ON tdtdt.MaKhungTrinhDo = knlnn.Ma;
