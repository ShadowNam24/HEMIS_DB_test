-- =============================================
-- View: V_ThongTinKiemDinh
-- Mô tả: Hiển thị thông tin kiểm định chương trình (Section IV)
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_ThongTinKiemDinh_CTDT AS
SELECT 
    ttkd.ID,
    ctdt.TenChuongTrinh AS TenChuongTrinhDaoTao,
    ctdt.MaChuongTrinhDaoTao,
    tckd.TenToChuc AS ToChucKiemDinh,
    kqkd.TenKetQua AS KetQuaKiemDinh,
    ttkd.SoQuyetDinh,
    TO_CHAR(ttkd.NgayCapChungNhanKiemDinh, 'DD/MM/YYYY') AS NgayCapChungNhanKiemDinh,
    TO_CHAR(ttkd.ThoiHanKiemDinh, 'DD/MM/YYYY') AS ThoiHanKiemDinh
FROM ThongTinKiemDinh_CTDT ttkd
INNER JOIN ChuongTrinhDaoTao ctdt ON ttkd.ChuongTrinhDaoTaoID = ctdt.ID
INNER JOIN DM_ToChucKiemDinh tckd ON ttkd.MaToChucKiemDinh = tckd.Ma
INNER JOIN DM_KetQuaKiemDinh kqkd ON ttkd.MaKetQuaKiemDinh = kqkd.Ma;
