-- =============================================
-- View: V_DoiTuongThamGiaKHCN
-- Mô tả: Hiển thị danh sách đối tượng tham gia KHCN
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_DoiTuongThamGiaKHCN AS
SELECT 
    dttg.ID,
    ltg.TenLoaiThamGia AS LoaiThamGia,
    dttg.MaLoaiThamGiaChiTiet AS MaLoaiThamGia,
    dttg.MaDoiTuongThamGia,
    vt.TenVaiTro AS VaiTro,
    pl.TenPhanLoaiDoiTuong AS PhanLoai
FROM DoiTuongThamGiaKHCN dttg
LEFT JOIN DM_LoaiThamGiaKHCN ltg ON dttg.MaLoaiThamGia = ltg.Ma
LEFT JOIN DM_VaiTroThamGia vt ON dttg.MaVaiTro = vt.Ma
LEFT JOIN DM_PhanLoaiDoiTuongKHCN pl ON dttg.MaPhanLoai = pl.Ma;
