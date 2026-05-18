-- =============================================
-- View: V_QuaTrinhDaoTao
-- Mô tả: Hiển thị thông tin quá trình đào tạo
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_QuaTrinhDaoTao AS
SELECT 
    qtdt.ID,
    cb.Ho || ' ' || cb.Ten AS HoVaTen,
    cb.SoCCCD,
    tddt.TenTrinhDo AS TrinhDoDaoTao,
    qt.TenNuoc AS QuocGiaDaoTao,
    qtdt.CoSoDaoTao,
    TO_CHAR(qtdt.ThoiGianBatDau, 'DD/MM/YYYY') AS ThoiGianBatDau,
    TO_CHAR(qtdt.ThoiGianKetThuc, 'DD/MM/YYYY') AS ThoiGianKetThuc,
    qtdt.MaNganhDaoTao AS NganhDaoTao,
    qtdt.NamTotNghiep,
    lhdt.TenLoaiHinh AS LoaiHinhDaoTao
FROM QuaTrinhDaoTao qtdt
INNER JOIN CanBo cb ON qtdt.CanBoID = cb.ID
LEFT JOIN DM_TrinhDoDaoTao tddt ON qtdt.MaTrinhDoDaoTao = tddt.Ma
LEFT JOIN DM_QuocTich qt ON qtdt.MaQuocGiaDaoTao = qt.Ma
LEFT JOIN DM_LoaiHinhDaoTao lhdt ON qtdt.MaLoaiHinhDaoTao = lhdt.Ma;
