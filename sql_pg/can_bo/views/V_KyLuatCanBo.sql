-- =============================================
-- View: V_KyLuatCanBo
-- Mô tả: Hiển thị thông tin kỷ luật
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_KyLuatCanBo AS
SELECT 
    kl.ID,
    cb.Ho || ' ' || cb.Ten AS HoVaTen,
    cb.SoCCCD,
    lkl.TenLoaiKyLuat AS LoaiKyLuat,
    kl.LyDo,
    ckt.Ten AS CapQuyetDinh,
    TO_CHAR(kl.NgayQuyetDinh, 'DD/MM/YYYY') AS NgayQuyetDinh,
    kl.SoQuyetDinh,
    kl.NamBiKyLuat
FROM KyLuatCanBo kl
INNER JOIN CanBo cb ON kl.CanBoID = cb.ID
LEFT JOIN DM_LoaiKyLuatCanBo lkl ON kl.MaLoaiKyLuat = lkl.Ma
LEFT JOIN DM_CapKhenThuong ckt ON kl.MaCapQuyetDinh = ckt.Ma;
