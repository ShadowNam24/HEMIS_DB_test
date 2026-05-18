-- =============================================
-- View: V_KhenThuong
-- Mô tả: Hiển thị thông tin khen thưởng
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_KhenThuong AS
SELECT 
    kt.ID,
    nh.SoCCCD,
    ltdgt.Ten AS LoaiThiDuaGiaiThuong,
    tdgtkt.Ten AS ThiDuaGiaiThuongKhenThuong,
    kt.SoQDKhenThuong,
    ptkt.Ten AS PhuongThucKhenThuong,
    kt.NamKhenThuong,
    ckt.Ten AS CapKhenThuong
FROM KhenThuong kt
INNER JOIN NguoiHoc nh ON kt.NguoiHocID = nh.ID
LEFT JOIN DM_LoaiThiDuaGiaiThuong ltdgt ON kt.MaLoaiThiDuaGiaiThuong = ltdgt.Ma
LEFT JOIN DM_ThiDuaGiaiThuongKhenThuong tdgtkt ON kt.MaThiDuaGiaiThuong = tdgtkt.ID
LEFT JOIN DM_PhuongThucKhenThuong ptkt ON kt.MaPhuongThucKhenThuong = ptkt.Ma
LEFT JOIN DM_CapKhenThuong ckt ON kt.MaCapKhenThuong = ckt.Ma;
