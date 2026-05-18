-- =============================================
-- View: V_ThongTinKiemDinh
-- Mô tả: Hiển thị thông tin kiểm định cơ sở giáo dục
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_ThongTinKiemDinh_CSGD AS
SELECT 
    ttkd.ID,
    tckd.TenToChuc AS ToChucKiemDinh,
    kqkd.TenKetQua AS KetQuaKiemDinh,
    ttkd.SoQuyetDinhKiemDinh,
    TO_CHAR(ttkd.NgayCapChungNhanKiemDinh, 'DD/MM/YYYY') AS NgayCapChungNhanKiemDinh,
    TO_CHAR(ttkd.ThoiHanKiemDinh, 'DD/MM/YYYY') AS ThoiHanKiemDinh
FROM ThongTinKiemDinh_CSGD ttkd
LEFT JOIN DM_ToChucKiemDinh tckd ON ttkd.MaToChucKiemDinh = tckd.Ma
LEFT JOIN DM_KetQuaKiemDinh kqkd ON ttkd.MaKetQuaKiemDinh = kqkd.Ma;
