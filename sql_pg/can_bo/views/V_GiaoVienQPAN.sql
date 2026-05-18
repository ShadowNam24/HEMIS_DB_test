-- =============================================
-- View: V_GiaoVienQPAN
-- Mô tả: Hiển thị thông tin giáo viên QPAN
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_GiaoVienQPAN AS
SELECT 
    gv.ID,
    cb.Ho || ' ' || cb.Ten AS HoVaTen,
    cb.SoCCCD,
    gv.NamBatDauBietPhai,
    gv.SoNamBietPhai,
    lgv.TenLoai AS LoaiGVQuocPhong,
    dtqp.TenDaoTao AS DaoTaoGDQPAN,
    qham.TenQuanHam AS QuanHam,
    gv.SoTruongCongTac
FROM GiaoVienQPAN gv
INNER JOIN CanBo cb ON gv.CanBoID = cb.ID
LEFT JOIN DM_LoaiGiangVienQuocPhong lgv ON gv.MaLoaiGVQuocPhong = lgv.Ma
LEFT JOIN DM_DaoTaoGDQPAN dtqp ON gv.MaDaoTaoGDQPAN = dtqp.Ma
LEFT JOIN DM_QuanHam qham ON gv.MaQuanHam = qham.Ma;
