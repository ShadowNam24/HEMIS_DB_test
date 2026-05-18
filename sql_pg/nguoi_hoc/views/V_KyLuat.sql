-- =============================================
-- View: V_KyLuat
-- Mô tả: Hiển thị thông tin kỷ luật
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_KyLuat AS
SELECT 
    kl.ID,
    nh.SoCCCD,
    lkl.Ten AS LoaiKyLuat,
    kl.LyDo,
    cqd.Ten AS CapQuyetDinh,
    kl.SoQuyetDinh,
    TO_CHAR(kl.NgayQuyetDinh, 'DD/MM/YYYY') AS NgayQuyetDinh,
    kl.NamBiKyLuat
FROM KyLuat kl
INNER JOIN NguoiHoc nh ON kl.NguoiHocID = nh.ID
LEFT JOIN DM_LoaiKyLuat lkl ON kl.MaLoaiKyLuat = lkl.Ma
LEFT JOIN DM_CapKhenThuong cqd ON kl.MaCapQuyetDinh = cqd.Ma;
