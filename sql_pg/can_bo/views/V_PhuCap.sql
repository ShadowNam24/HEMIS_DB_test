-- =============================================
-- View: V_PhuCap
-- Mô tả: Hiển thị thông tin phụ cấp
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_PhuCap AS
SELECT 
    pc.ID,
    cb.Ho || ' ' || cb.Ten AS HoVaTen,
    cb.SoCCCD,
    pc.PhuCapThuHutNghe,
    pc.PhuCapThamNien,
    pc.PhuCapUuDaiNghe,
    pc.PhuCapChucVu,
    pc.PhuCapDocHai,
    pc.PhuCapKhac,
    bl.TenBac AS BacLuong,
    pc.PhanTramVuotKhung,
    hsl.HeSo AS HeSoLuong,
    TO_CHAR(pc.NgayHuongLuong, 'DD/MM/YYYY') AS NgayHuongLuong
FROM PhuCap pc
INNER JOIN CanBo cb ON pc.CanBoID = cb.ID
LEFT JOIN DM_BacLuong bl ON pc.MaBacLuong = bl.Ma
LEFT JOIN DM_HeSoLuong hsl ON pc.MaHeSoLuong = hsl.Ma;
