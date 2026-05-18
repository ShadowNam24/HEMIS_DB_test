-- =============================================
-- View: V_DonViLienKetDaoTao
-- Mô tả: Hiển thị thông tin đơn vị liên kết đào tạo
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_DonViLienKetDaoTao AS
SELECT 
    dvlk.ID,
    dvlk.MaDonViLienKet,
    dvlk.TenDonViLienKet,
    dvlk.DiaChi,
    dvlk.DienThoai,
    llk.TenLienKet AS LoaiLienKet
FROM DonViLienKetDaoTao dvlk
LEFT JOIN DM_LoaiLienKet llk ON dvlk.MaLoaiLienKet = llk.Ma;
