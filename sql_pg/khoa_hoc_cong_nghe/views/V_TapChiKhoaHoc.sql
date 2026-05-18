-- =============================================
-- View: V_TapChiKhoaHoc
-- Mô tả: Hiển thị thông tin tạp chí khoa học
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_TapChiKhoaHoc AS
SELECT 
    tc.ID,
    tc.MaTapChi,
    tc.TenTapChiTiengViet,
    tc.TenTapChiTiengAnh,
    tc.MaChuanISSN AS MaChuanISSNeISSN,
    lvnc.TenLinhVuc AS LinhVucXuatBan,
    tctn.TenLoaiTapChiTrongNuoc AS XepLoaiTapChi,
    tc.SoBaiBaoNam,
    tc.NamPhatHanh
FROM TapChiKhoaHoc tc
LEFT JOIN DM_LinhVucNghienCuu lvnc ON tc.MaLinhVucXuatBan = lvnc.Ma
LEFT JOIN DM_TapChiTrongNuoc tctn ON tc.MaXepLoaiTapChi = tctn.Ma;
