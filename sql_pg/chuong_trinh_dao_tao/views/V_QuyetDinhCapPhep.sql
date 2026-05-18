-- =============================================
-- View: V_QuyetDinhCapPhep
-- Mô tả: Hiển thị quyết định cấp phép chương trình (Section III)
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_QuyetDinhCapPhep AS
SELECT 
    qdcp.ID,
    ctdt.TenChuongTrinh AS TenChuongTrinhDaoTao,
    ctdt.MaChuongTrinhDaoTao,
    lqd.TenQuyetDinh AS LoaiQuyetDinh,
    qdcp.SoQuyetDinh,
    TO_CHAR(qdcp.NgayBanHanhQuyetDinh, 'DD/MM/YYYY') AS NgayBanHanhQuyetDinh,
    htdt.TenHinhThuc AS HinhThucDaoTao
FROM QuyetDinhCapPhep qdcp
INNER JOIN ChuongTrinhDaoTao ctdt ON qdcp.ChuongTrinhDaoTaoID = ctdt.ID
INNER JOIN DM_LoaiQuyetDinhCTDT lqd ON qdcp.MaLoaiQuyetDinh = lqd.Ma
INNER JOIN DM_HinhThucDaoTao htdt ON qdcp.MaHinhThucDaoTao = htdt.Ma;
