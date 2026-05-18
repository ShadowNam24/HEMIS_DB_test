-- =============================================
-- View: V_HoatDongBaoVeMoiTruong
-- Mô tả: Hiển thị thông tin hoạt động bảo vệ môi trường
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_HoatDongBaoVeMoiTruong AS
SELECT 
    bvmt.ID,
    bvmt.TenNhiemVuBVMT,
    pcnv.TenPhanCap AS CapQuanLyNhiemVu,
    cqcq.TenCoQuanChuQuan AS CoQuanChuQuan,
    bvmt.CoQuanChuTri,
    lnv.TenLoaiNhiemVu AS LoaiNhiemVu,
    bvmt.TongKinhPhi AS TongKinhPhiCuaNhiemVu,
    nkp.TenNguonKinhPhi AS NguonKinhPhi,
    TO_CHAR(bvmt.ThoiGianBatDau, 'DD/MM/YYYY') AS ThoiGianBatDau,
    TO_CHAR(bvmt.ThoiGianKetThuc, 'DD/MM/YYYY') AS ThoiGianKetThuc,
    bvmt.DanhGiaKetQua AS DanhGiaKetQuaNhiemVu,
    bvmt.SanPhamChinh AS SanPhamChinhCuaNhiemVu,
    bvmt.DonViLuuTru AS DonViThucHienLuuTru,
    ttnv.TenTinhTrangNhiemVu AS TinhTrangCuaNhiemVu
FROM HoatDongBaoVeMoiTruong bvmt
LEFT JOIN DM_PhanCapNhiemVuKHCN pcnv ON bvmt.MaCapQuanLy = pcnv.Ma
LEFT JOIN DM_CoQuanChuQuan cqcq ON bvmt.MaCoQuanChuQuan = cqcq.Ma
LEFT JOIN DM_LoaiNhiemVuBaoVeMoiTruong lnv ON bvmt.MaLoaiNhiemVu = lnv.Ma
LEFT JOIN DM_NguonKinhPhiKHCN nkp ON bvmt.MaNguonKinhPhi = nkp.Ma
LEFT JOIN DM_TinhTrangNhiemVuKHCN ttnv ON bvmt.MaTinhTrangNhiemVu = ttnv.Ma;
