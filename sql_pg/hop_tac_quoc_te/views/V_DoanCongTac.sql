-- =============================================
-- View: V_DoanCongTac
-- Mô tả: Hiển thị thông tin đoàn công tác
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_DoanCongTac AS
SELECT 
    dc.ID,
    dc.MaDoanCongTac,
    pld.TenPhanLoai AS PhanLoaiDoanVaoRa,
    dc.TenDoanCongTac,
    dc.SoQuyetDinh,
    TO_CHAR(dc.NgayQuyetDinh, 'DD/MM/YYYY') AS NgayQuyetDinh,
    qt.TenNuoc AS QuocGiaDoanDuocCu,
    TO_CHAR(dc.ThoiGianBatDau, 'DD/MM/YYYY') AS ThoiGianBatDau,
    TO_CHAR(dc.ThoiGianKetThuc, 'DD/MM/YYYY') AS ThoiGianKetThuc,
    dc.MucDichCongTac,
    dc.KetQuaCongTac
FROM DoanCongTac dc
LEFT JOIN DM_PhanLoaiDoanVaoRa pld ON dc.MaPhanLoaiDoanVaoRa = pld.Ma
LEFT JOIN DM_QuocTich qt ON dc.MaQuocGiaDoanDuocCu = qt.Ma;
