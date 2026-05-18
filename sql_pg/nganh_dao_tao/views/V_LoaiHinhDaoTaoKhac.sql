-- =============================================
-- View: V_LoaiHinhDaoTaoKhac
-- Mô tả: Hiển thị loại hình đào tạo khác được cho phép mở ngành (Phần V)
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_LoaiHinhDaoTaoKhac AS
SELECT 
    lhdt.ID,
    lhdt.MaNganhDaoTao,
    lh.TenLoaiHinh AS LoaiHinhDaoTao,
    lhdt.SoQDChoPhep,
    TO_CHAR(lhdt.NgayQDChoPhep, 'DD/MM/YYYY') AS NgayQDChoPhep
FROM LoaiHinhDaoTaoKhac lhdt
INNER JOIN DM_LoaiHinhDaoTao lh ON lhdt.MaLoaiHinhDaoTao = lh.Ma;
