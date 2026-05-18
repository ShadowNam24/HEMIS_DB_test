-- =============================================
-- View: V_ThiDuaKhenThuong
-- Mô tả: Hiển thị thông tin thi đua khen thưởng cơ sở giáo dục
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_ThiDuaKhenThuong AS
SELECT 
    tdkt.ID,
    ltdgt.Ten AS LoaiDanhHieu,
    tdgtkt.Ten AS DanhHieuKhenThuong,
    tdkt.SoQuyetDinhKhenThuong,
    ptkt.Ten AS PhuongThucKhenThuong,
    tdkt.NamKhenThuong,
    ckt.Ten AS CapKhenThuong
FROM ThiDuaKhenThuong tdkt
LEFT JOIN DM_LoaiThiDuaGiaiThuong ltdgt ON tdkt.MaLoaiDanhHieu = ltdgt.Ma
LEFT JOIN DM_ThiDuaGiaiThuongKhenThuong tdgtkt ON tdkt.DanhHieuKhenThuongID = tdgtkt.ID
LEFT JOIN DM_PhuongThucKhenThuong ptkt ON tdkt.MaPhuongThucKhenThuong = ptkt.Ma
LEFT JOIN DM_CapKhenThuong ckt ON tdkt.MaCapKhenThuong = ckt.Ma;
