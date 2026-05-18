-- =============================================
-- View: V_DeAnDuAnChuongTrinh
-- Mô tả: Hiển thị thông tin đề án/dự án/chương trình
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_DeAnDuAnChuongTrinh AS
SELECT 
    da.ID,
    da.MaDeAn,
    da.TenDeAn,
    da.NoiDungTomTat,
    da.MucTieu,
    TO_CHAR(da.ThoiGianHopTacTu, 'DD/MM/YYYY') AS ThoiGianHopTacTu,
    TO_CHAR(da.ThoiGianHopTacDen, 'DD/MM/YYYY') AS ThoiGianHopTacDen,
    da.TongKinhPhi,
    nkp.TenNguonKinhPhi AS NguonKinhPhi
FROM DeAnDuAnChuongTrinh da
LEFT JOIN DM_NguonKinhPhiDeAn nkp ON da.MaNguonKinhPhi = nkp.Ma;
