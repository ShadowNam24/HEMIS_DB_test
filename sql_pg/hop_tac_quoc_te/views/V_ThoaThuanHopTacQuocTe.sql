-- =============================================
-- View: V_ThoaThuanHopTacQuocTe
-- Mô tả: Hiển thị thông tin thỏa thuận hợp tác quốc tế
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_ThoaThuanHopTacQuocTe AS
SELECT 
    tt.ID,
    tt.MaThoaThuan,
    tt.TenThoaThuan,
    tt.NoiDungTomTat,
    tt.TenToChucCaNhanHopTac,
    TO_CHAR(tt.NgayKyKet, 'DD/MM/YYYY') AS NgayKyKet,
    tt.SoVanBanKyKet,
    qt.TenNuoc AS QuocGiaHopTac,
    TO_CHAR(tt.NgayHetHan, 'DD/MM/YYYY') AS NgayHetHan
FROM ThoaThuanHopTacQuocTe tt
LEFT JOIN DM_QuocTich qt ON tt.MaQuocGiaHopTac = qt.Ma;
