-- =============================================
-- View: V_TaiSanTriTue
-- Mô tả: Hiển thị thông tin tài sản trí tuệ
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_TaiSanTriTue AS
SELECT 
    ts.ID,
    ts.MaNhiemVuKHCN AS MaNhiemVuKHCN,
    ts.MaGiaiPhapSangChe,
    ts.TenTaiSanTriTue,
    ts.ToChucCapBangGiayChungNhan,
    lts.TenLoaiTaiSanTriTue AS LoaiTaiSanTriTue,
    ts.NamDuocCapBang AS NamDuocCapBangGiayChungNhan,
    ts.ToChucCapBang,
    ts.SoBang,
    TO_CHAR(ts.NgayCap, 'DD/MM/YYYY') AS NgayCap,
    ts.SoDon,
    TO_CHAR(ts.NgayNopDon, 'DD/MM/YYYY') AS NgayNopDon,
    ts.QuyetDinhCapBang AS QuyetDinhCapBangGiayChungNhan,
    ts.CongBoBang,
    ts.IPC,
    ts.ChuSoHuu,
    ts.TacGiaSangChe AS TacGiaSangCheGiaiPhap,
    ts.TomTatNoiDung AS TomTatNoiDungTaiSanTriTue,
    ts.NguoiChuTri,
    ts.NamDuocChapNhanDonHopLe
FROM TaiSanTriTue ts
LEFT JOIN DM_LoaiTaiSanTriTue lts ON ts.MaLoaiTaiSanTriTue = lts.Ma;
