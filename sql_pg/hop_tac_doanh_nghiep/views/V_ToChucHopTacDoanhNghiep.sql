-- =============================================
-- View: V_ToChucHopTacDoanhNghiep
-- Mô tả: Hiển thị thông tin tổ chức hợp tác doanh nghiệp
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_ToChucHopTacDoanhNghiep AS
SELECT 
    tchtdn.ID,
    tchtdn.MaHopTacDoanhNghiep,
    tchtdn.TenHopTacDoanhNghiep,
    tchtdn.NoiDungHopTac,
    TO_CHAR(tchtdn.NgayKyKet, 'DD/MM/YYYY') AS NgayKyKet,
    tchtdn.KetQuaHopTac,
    ltc.TenLoai AS LoaiDeAn,
    tchtdn.GiaTriGiaoDichKHCN
FROM ToChucHopTacDoanhNghiep tchtdn
LEFT JOIN DM_LoaiToChuc ltc ON tchtdn.MaLoaiDeAn = ltc.Ma;
