-- =============================================
-- View: V_ChuyenGiaoCongNgheVaDaoTao
-- Mô tả: Hiển thị thông tin chuyển giao công nghệ và đào tạo
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_ChuyenGiaoCongNgheVaDaoTao AS
SELECT 
    cg.ID,
    cg.MaNhiemVuKHCN,
    cg.MaSoHopDong,
    cg.Ten,
    cg.TongChiPhiThucHien,
    cg.TongThoiGianThucHien,
    htcg.TenHinhThuc AS HinhThucChuyenGiaoCongNghe,
    cg.PhuongThucChuyenGiao AS PhuongThucChuyenGiaoCongNghe,
    cg.ChuSoHuu,
    cg.DonViChuTri,
    cg.DonViPhoiHop,
    cg.DonViNhanChuyenGiao,
    cg.TomTat,
    cg.TenDuAn,
    cg.GiaTriHopDong,
    nkt.TenNganhKinhTe AS NganhKinhTe,
    tthd.TenTrangThaiHopDong AS TinhTrangHopDong,
    cg.SoNguoiDuocDaoTao,
    lvnc.TenLinhVuc AS LinhVucNghienCuuKhoaHoc
FROM ChuyenGiaoCongNgheVaDaoTao cg
LEFT JOIN DM_HinhThucChuyenGiaoCongNghe htcg ON cg.MaHinhThucChuyenGiao = htcg.Ma
LEFT JOIN DM_NganhKinhTe nkt ON cg.MaNganhKinhTe = nkt.Ma
LEFT JOIN DM_TrangThaiHopDong tthd ON cg.MaTrangThaiHopDong = tthd.Ma
LEFT JOIN DM_LinhVucNghienCuu lvnc ON cg.MaLinhVucNghienCuu = lvnc.Ma;
