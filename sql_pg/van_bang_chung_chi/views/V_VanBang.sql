-- =============================================
-- View: V_VanBang
-- Mô tả: Hiển thị thông tin văn bằng chứng chỉ với lookup danh mục
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_VanBang AS
SELECT 
    t.ID,
    t.SoCCCD,
    t.HoVaTen,
    t.TenVanBang,
    t.MaChuongTrinhDaoTao,
    t.TenDonViCapBang,
    TO_CHAR(t.NgayCap, 'DD/MM/YYYY') AS NgayCap,
    t.NamTotNghiep,
    dmltn.TenLoaiTotNghiep AS LoaiTotNghiep,
    t.SoQuyetDinhCongNhanTotNghiep,
    TO_CHAR(t.NgayQuyetDinhCongNhanTotNghiep, 'DD/MM/YYYY') AS NgayQuyetDinhCongNhanTotNghiep,
    t.SoHieuVanBang,
    t.SoVaoSoGocCapVanBang,
    t.SoQuyetDinhThanhLapHoiDong,
    TO_CHAR(t.NgayBaoVe, 'DD/MM/YYYY') AS NgayBaoVe,
    t.LinkFileScan
FROM VanBang t
LEFT JOIN ChuongTrinhDaoTao ctdt ON t.MaChuongTrinhDaoTao = ctdt.MaChuongTrinhDaoTao
LEFT JOIN DM_LoaiTotNghiep dmltn ON t.MaLoaiTotNghiep = dmltn.Ma;
