-- =============================================
-- View: V_ChiTieuTuyenSinh
-- Mô tả: Hiển thị thông tin chỉ tiêu tuyển sinh theo ngành
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_ChiTieuTuyenSinh AS
SELECT 
    ctts.ID,
    lhdt.TenLoaiHinh AS LoaiHinhDaoTao,
    ctts.MaNganhDaoTao,
    ctts.Nam,
    ctts.ChiTieu
FROM ChiTieuTuyenSinh ctts
LEFT JOIN DM_LoaiHinhDaoTao lhdt ON ctts.MaLoaiHinhDaoTao = lhdt.Ma;
