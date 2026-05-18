-- =============================================
-- View: V_NhiemVuKHCN
-- Mô tả: Hiển thị thông tin nhiệm vụ khoa học công nghệ
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_NhiemVuKHCN AS
SELECT 
    nv.ID,
    nv.MaNhiemVu,
    nv.TenNhiemVu,
    pcnv.TenPhanCap AS CapQuanLyNhiemVu,
    cqcq.TenCoQuanChuQuan AS CoQuanChuQuan,
    nv.CoQuanChuTri,
    nv.NguoiChuTri,
    plnv.TenPhanLoaiNhiemVu AS PhanLoaiNhiemVu,
    nv.ThuocNhiemVu,
    lvnc.TenLinhVuc AS LinhVucNghienCuuKhoaHoc,
    nv.TongKinhPhi AS TongKinhPhiCuaNhiemVu,
    nkp.TenNguonKinhPhi AS NguonKinhPhi,
    TO_CHAR(nv.ThoiGianBatDau, 'DD/MM/YYYY') AS ThoiGianBatDau,
    TO_CHAR(nv.ThoiGianKetThuc, 'DD/MM/YYYY') AS ThoiGianKetThuc,
    nv.DanhGiaKetQua AS DanhGiaKetQuaNhiemVu,
    nv.SanPhamChinh AS SanPhamChinhCuaNhiemVu,
    ttnv.TenTinhTrangNhiemVu AS TinhTrangCuaNhiemVu
FROM NhiemVuKHCN nv
LEFT JOIN DM_PhanCapNhiemVuKHCN pcnv ON nv.MaCapQuanLy = pcnv.Ma
LEFT JOIN DM_CoQuanChuQuan cqcq ON nv.MaCoQuanChuQuan = cqcq.Ma
LEFT JOIN DM_PhanLoaiNhiemVuKHCN plnv ON nv.MaPhanLoaiNhiemVu = plnv.Ma
LEFT JOIN DM_LinhVucNghienCuu lvnc ON nv.MaLinhVucNghienCuu = lvnc.Ma
LEFT JOIN DM_NguonKinhPhiKHCN nkp ON nv.MaNguonKinhPhi = nkp.Ma
LEFT JOIN DM_TinhTrangNhiemVuKHCN ttnv ON nv.MaTinhTrangNhiemVu = ttnv.Ma;
