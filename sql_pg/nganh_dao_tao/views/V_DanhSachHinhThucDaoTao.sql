-- =============================================
-- View: V_DanhSachHinhThucDaoTao
-- Mô tả: Hiển thị danh sách hình thức đào tạo của ngành (Phần VI)
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_DanhSachHinhThucDaoTao AS
SELECT 
    dsht.ID,
    dsht.MaNganhDaoTao,
    htdthtts.Ten AS HinhThucDaoTao,
    dsht.KeHoachDaoTaoChuan
FROM DanhSachHinhThucDaoTao dsht
INNER JOIN DM_HinhThucDaoTaoTheoHTTS htdthtts ON dsht.MaHinhThucDaoTaoTheoHTTS = htdthtts.Ma;
