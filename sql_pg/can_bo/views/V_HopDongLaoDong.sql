-- =============================================
-- View: V_HopDongLaoDong
-- Mô tả: Hiển thị thông tin hợp đồng lao động
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_HopDongLaoDong AS
SELECT 
    hdld.ID,
    cb.Ho || ' ' || cb.Ten AS HoVaTen,
    cb.SoCCCD,
    hdld.SoHopDong,
    lhd.TenLoai AS LoaiHopDong,
    hdld.SoQuyetDinh,
    TO_CHAR(hdld.NgayQuyetDinh, 'DD/MM/YYYY') AS NgayQuyetDinh,
    TO_CHAR(hdld.HieuLucTuNgay, 'DD/MM/YYYY') AS HieuLucTuNgay,
    TO_CHAR(hdld.HieuLucDenNgay, 'DD/MM/YYYY') AS HieuLucDenNgay,
    tthd.TenTinhTrang AS TinhTrangHopDong,
    CASE WHEN hdld.LamViecToanThoiGian = TRUE THEN 'Có' ELSE 'Không' END AS LamViecToanThoiGian
FROM HopDongLaoDong hdld
INNER JOIN CanBo cb ON hdld.CanBoID = cb.ID
LEFT JOIN DM_LoaiHopDong lhd ON hdld.MaLoaiHopDong = lhd.Ma
LEFT JOIN DM_TinhTrangHopDong tthd ON hdld.MaTinhTrangHopDong = tthd.Ma;
