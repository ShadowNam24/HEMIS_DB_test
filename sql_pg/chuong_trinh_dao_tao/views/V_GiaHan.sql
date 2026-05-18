-- =============================================
-- View: V_GiaHan
-- Mô tả: Hiển thị danh sách gia hạn chương trình (Section V)
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_GiaHan AS
SELECT 
    gh.ID,
    ctdt.TenChuongTrinh AS TenChuongTrinhDaoTao,
    ctdt.MaChuongTrinhDaoTao,
    gh.SoQuyetDinhGiaHan,
    TO_CHAR(gh.NgayBanHanhVanBanGiaHan, 'DD/MM/YYYY') AS NgayBanHanhVanBanGiaHan,
    gh.GiaHanLanThu
FROM GiaHan gh
INNER JOIN ChuongTrinhDaoTao ctdt ON gh.ChuongTrinhDaoTaoID = ctdt.ID;
