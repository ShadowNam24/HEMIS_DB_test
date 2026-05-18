-- =============================================
-- View: V_ThongTinNhomNganhDaoTao
-- Mô tả: Hiển thị thông tin nhóm ngành đào tạo (Phần IV)
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_ThongTinNhomNganhDaoTao AS
SELECT 
    ttnn.ID,
    lvdt.TenLinhVuc AS LinhVucDaoTao,
    ttnn.MaNhomNganh AS NhomNganh,
    ttnn.MaNganhDaoTao
FROM ThongTinNhomNganhDaoTao ttnn
INNER JOIN DM_LinhVucDaoTao lvdt ON ttnn.MaLinhVucDaoTao = lvdt.Ma;
