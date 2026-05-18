-- =============================================
-- View: V_NamApDung
-- Mô tả: Hiển thị danh sách năm áp dụng chương trình (Section II)
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_NamApDung AS
SELECT 
    nad.ID,
    ctdt.TenChuongTrinh AS TenChuongTrinhDaoTao,
    ctdt.MaChuongTrinhDaoTao,
    nad.MaChuongTrinhNamApDung,
    nad.SoTinChiToiThieuTotNghiep,
    nad.TongHocPhiToanKhoa,
    nad.NamApDung,
    nad.ChiTieuTuyenSinhHangNam
FROM NamApDung nad
INNER JOIN ChuongTrinhDaoTao ctdt ON nad.ChuongTrinhDaoTaoID = ctdt.ID;
