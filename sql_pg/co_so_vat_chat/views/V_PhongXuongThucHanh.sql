-- =============================================
-- View: V_PhongXuongThucHanh
-- Mô tả: Hiển thị thông tin phòng xưởng thực hành
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_PhongXuongThucHanh AS
SELECT 
    pxth.ID,
    pxth.MaCongTrinhCSVC,
    lvdt.TenLinhVuc AS PhucVuNganh,
    pxth.MucDoDapUngNhuCauNCKH,
    pxth.NamDuaVaoSuDung
FROM PhongXuongThucHanh pxth
LEFT JOIN DM_LinhVucDaoTao lvdt ON pxth.MaLinhVucDaoTao = lvdt.Ma;
