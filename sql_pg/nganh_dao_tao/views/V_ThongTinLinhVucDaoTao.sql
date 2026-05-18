-- =============================================
-- View: V_ThongTinLinhVucDaoTao
-- Mô tả: Hiển thị thông tin lĩnh vực đào tạo (Phần III)
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_ThongTinLinhVucDaoTao AS
SELECT 
    ttlv.ID,
    kn.TenKhoiNganh AS KhoiNganh,
    lvdt.TenLinhVuc AS LinhVucDaoTao
FROM ThongTinLinhVucDaoTao ttlv
INNER JOIN DM_KhoiNganh kn ON ttlv.MaKhoiNganh = kn.Ma
INNER JOIN DM_LinhVucDaoTao lvdt ON ttlv.MaLinhVucDaoTao = lvdt.Ma;
