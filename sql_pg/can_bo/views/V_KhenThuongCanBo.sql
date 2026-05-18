-- =============================================
-- View: V_KhenThuongCanBo
-- Mô tả: Hiển thị thông tin khen thưởng
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_KhenThuongCanBo AS
SELECT 
    kt.ID,
    ltdgt.Ten AS LoaiKhenThuong,
    cb.Ho || ' ' || cb.Ten AS HoVaTen,
    cb.SoCCCD,
    tdgtkt.Ten AS ThiDuaGiaiThuong,
    kt.SoQDKhenThuong,
    ptkt.Ten AS PhuongThucKhenThuong,
    kt.NamKhenThuong,
    ckt.Ten AS CapKhenThuong
FROM KhenThuongCanBo kt
INNER JOIN CanBo cb ON kt.CanBoID = cb.ID
LEFT JOIN DM_LoaiThiDuaGiaiThuong ltdgt ON kt.MaLoaiThiDuaGiaiThuong = ltdgt.Ma
LEFT JOIN DM_ThiDuaGiaiThuongKhenThuong tdgtkt ON kt.MaThiDuaGiaiThuong = tdgtkt.ID
LEFT JOIN DM_PhuongThucKhenThuong ptkt ON kt.MaPhuongThucKhenThuong = ptkt.Ma
LEFT JOIN DM_CapKhenThuong ckt ON kt.MaCapKhenThuong = ckt.Ma;
