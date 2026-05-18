-- =============================================
-- View: V_NhomNghienCuuManh
-- Mô tả: Hiển thị thông tin nhóm nghiên cứu mạnh
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_NhomNghienCuuManh AS
SELECT 
    nncm.ID,
    nncm.MaNhomNghienCuuManh,
    nncm.TenNhomNghienCuuManh,
    nncm.SoQuyetDinhThanhLap,
    nncm.ToChucBanHanh,
    TO_CHAR(nncm.NgayThangNamQuyetDinh, 'DD/MM/YYYY') AS NgayThangNamQuyetDinh,
    nncm.CacNhiemVuKHCN,
    nncm.TomTatKetQua AS TomTatKetQuaDatDuoc
FROM NhomNghienCuuManh nncm;
