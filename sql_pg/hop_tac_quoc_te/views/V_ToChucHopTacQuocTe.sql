-- =============================================
-- View: V_ToChucHopTacQuocTe
-- Mô tả: Hiển thị thông tin tổ chức hợp tác quốc tế
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_ToChucHopTacQuocTe AS
SELECT 
    tc.ID,
    tc.MaHopTac,
    tc.TenToChuc,
    qt.TenNuoc AS QuocGia,
    tc.NoiDung,
    TO_CHAR(tc.ThoiGianKyKet, 'DD/MM/YYYY') AS ThoiGianKyKet,
    tc.KetQuaHopTac,
    tc.LoaiToChuc
FROM ToChucHopTacQuocTe tc
LEFT JOIN DM_QuocTich qt ON tc.MaQuocGia = qt.Ma;
