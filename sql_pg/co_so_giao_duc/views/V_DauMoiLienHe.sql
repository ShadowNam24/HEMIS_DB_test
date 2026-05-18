-- =============================================
-- View: V_DauMoiLienHe
-- Mô tả: Hiển thị thông tin đầu mối liên hệ
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_DauMoiLienHe AS
SELECT 
    dmlh.ID,
    mdmlh.TenDauMoi AS LoaiDauMoiLienHe,
    dmlh.HoTen,
    dmlh.ChucVu,
    dmlh.SoDienThoai,
    dmlh.Email
FROM DauMoiLienHe dmlh
LEFT JOIN DM_MaDauMoiLienHe mdmlh ON dmlh.MaLoaiDauMoi = mdmlh.Ma;
