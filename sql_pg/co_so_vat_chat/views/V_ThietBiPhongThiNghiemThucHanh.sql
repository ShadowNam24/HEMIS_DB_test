-- =============================================
-- View: V_ThietBiPhongThiNghiemThucHanh
-- Mô tả: Hiển thị thông tin thiết bị phòng thí nghiệm thực hành
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_ThietBiPhongThiNghiemThucHanh AS
SELECT 
    tb.ID,
    tb.MaThietBi,
    tb.MaCongTrinhCSVC,
    tb.TenThietBi,
    tb.NamSanXuat,
    qt.TenNuoc AS XuatXu,
    tb.HangSanXuat,
    tb.SoLuongThietBiCungLoai,
    tb.NamDuaVaoSuDung,
    ttsd.Ten AS TinhTrangSuDung,
    tb.NgayChuyenTrangThai
FROM ThietBiPhongThiNghiemThucHanh tb
LEFT JOIN DM_TrangThaiSuDungCSVC ttsd ON tb.MaTinhTrangSuDung = ttsd.Ma
LEFT JOIN DM_QuocTich qt ON tb.MaQuocTich = qt.Ma;
