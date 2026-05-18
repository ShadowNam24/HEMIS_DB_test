-- =============================================
-- View: V_ThongTinKhoiNganh
-- Mô tả: Hiển thị thông tin khối ngành (Phần II)
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_ThongTinKhoiNganh AS
SELECT 
    ttkn.ID,
    kn.TenKhoiNganh AS KhoiNganh
FROM ThongTinKhoiNganh ttkn
INNER JOIN DM_KhoiNganh kn ON ttkn.MaKhoiNganh = kn.Ma;
