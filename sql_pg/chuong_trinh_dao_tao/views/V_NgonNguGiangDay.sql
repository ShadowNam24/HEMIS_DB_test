-- =============================================
-- View: V_NgonNguGiangDay
-- Mô tả: Hiển thị danh sách ngôn ngữ giảng dạy (Section VI)
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_NgonNguGiangDay AS
SELECT 
    nngd.ID,
    ctdt.TenChuongTrinh AS TenChuongTrinhDaoTao,
    ctdt.MaChuongTrinhDaoTao,
    nn.TenNgoaiNgu AS NgonNguGiangDay,
    knlnn.TenBac AS TrinhDoNgonNguDauVao
FROM NgonNguGiangDay nngd
INNER JOIN ChuongTrinhDaoTao ctdt ON nngd.ChuongTrinhDaoTaoID = ctdt.ID
INNER JOIN DM_NgoaiNgu nn ON nngd.MaNgonNguGiangDay = nn.Ma
LEFT JOIN DM_KhungNangLucNgoaiNgu knlnn ON nngd.MaTrinhDoNgonNguDauVao = knlnn.Ma;
