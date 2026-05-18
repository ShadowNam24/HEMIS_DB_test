-- =============================================
-- View: V_GiaiThuongKHCN
-- Mô tả: Hiển thị thông tin giải thưởng khoa học công nghệ
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_GiaiThuongKHCN AS
SELECT 
    gt.ID,
    gt.MaGiaiThuong,
    lgt.TenLoaiGiaiThuong AS LoaiGiaiThuong,
    gt.CoQuanToChuc,
    gt.TenDeTaiCongTrinh,
    gt.TenDonViDuocTraoGiai,
    mgt.TenMucGiaiThuong AS MucGiaiThuong,
    gt.QuyetDinhCapBangKhen,
    gt.CoQuanBanHanhQuyetDinh
FROM GiaiThuongKHCN gt
LEFT JOIN DM_LoaiGiaiThuongKHCN lgt ON gt.MaLoaiGiaiThuong = lgt.Ma
LEFT JOIN DM_MucGiaiThuongKHCN mgt ON gt.MaMucGiaiThuong = mgt.Ma;
