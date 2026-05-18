-- =============================================
-- View: V_ThongTinHopTacVoiToChuc
-- Mô tả: Hiển thị thông tin hợp tác với tổ chức
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_ThongTinHopTacVoiToChuc AS
SELECT 
    tt.ID,
    tt.MaHopTac,
    TO_CHAR(tt.ThoiGianHopTacTu, 'DD/MM/YYYY') AS ThoiGianHopTacTu,
    TO_CHAR(tt.ThoiGianHopTacDen, 'DD/MM/YYYY') AS ThoiGianHopTacDen,
    tt.TenThoaThuan,
    tt.ThongTinLienHeDoiTac,
    tt.MucTieu,
    tt.DonViTrienKhai,
    dmht.TenHinhThuc AS HinhThucHopTac,
    tt.SanPhamChinh
FROM ThongTinHopTacVoiToChuc tt
INNER JOIN ToChucHopTacQuocTe tc ON tt.MaHopTac = tc.MaHopTac
LEFT JOIN DM_HopTac dmht ON tt.MaHinhThucHopTac = dmht.Ma;
