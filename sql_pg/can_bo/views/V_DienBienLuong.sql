-- =============================================
-- View: V_DienBienLuong
-- Mô tả: Hiển thị thông tin diễn biến lương
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_DienBienLuong AS
SELECT 
    dbl.ID,
    cb.Ho || ' ' || cb.Ten AS HoVaTen,
    cb.SoCCCD,
    tddt.TenTrinhDo AS TrinhDoDaoTao,
    TO_CHAR(dbl.NgayThangNam, 'DD/MM/YYYY') AS NgayThangNam,
    bl.TenBac AS BacLuong,
    hsl.HeSo AS HeSoLuong
FROM DienBienLuong dbl
INNER JOIN CanBo cb ON dbl.CanBoID = cb.ID
LEFT JOIN DM_TrinhDoDaoTao tddt ON dbl.MaTrinhDoDaoTao = tddt.Ma
LEFT JOIN DM_BacLuong bl ON dbl.MaBacLuong = bl.Ma
LEFT JOIN DM_HeSoLuong hsl ON dbl.MaHeSoLuong = hsl.Ma;
