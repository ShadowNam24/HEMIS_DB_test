-- =============================================
-- View: V_ThongTinChung
-- Mô tả: Hiển thị thông tin chung người học
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_ThongTinChung AS
SELECT 
    nh.ID,
    nh.HoVaTen,
    TO_CHAR(nh.NgaySinh, 'DD/MM/YYYY') AS NgaySinh,
    gt.TenGioiTinh AS GioiTinh,
    nh.Email,
    nh.DienThoai,
    nh.SoCCCD,
    nh.SoSoBaoHiem,
    qt.TenNuoc AS QuocTich,
    dt.TenDanToc AS DanToc,
    tg.TenTonGiao AS TonGiao,
    lkt.TenLoaiKhuyetTat AS LoaiKhuyetTat,
    ttp.TenTinhThanhPho AS TinhThuongTru,
    xp.TenXaPhuong AS XaPhuongThuongTru,
    nh.NoiSinh,
    nh.QueQuan,
    TO_CHAR(nh.NgayVaoDoan, 'DD/MM/YYYY') AS NgayVaoDoan,
    TO_CHAR(nh.NgayVaoDang, 'DD/MM/YYYY') AS NgayVaoDang,
    TO_CHAR(nh.NgayVaoDangChinhThuc, 'DD/MM/YYYY') AS NgayVaoDangChinhThuc
FROM NguoiHoc nh
LEFT JOIN DM_GioiTinh gt ON nh.MaGioiTinh = gt.Ma
LEFT JOIN DM_QuocTich qt ON nh.MaQuocTich = qt.Ma
LEFT JOIN DM_DanToc dt ON nh.MaDanToc = dt.Ma
LEFT JOIN DM_TonGiao tg ON nh.MaTonGiao = tg.Ma
LEFT JOIN DM_LoaiKhuyetTat lkt ON nh.MaLoaiKhuyetTat = lkt.Ma
LEFT JOIN DM_TinhThanhPho ttp ON nh.MaTinhThuongTru = ttp.ID
LEFT JOIN DM_XaPhuong xp ON nh.MaXaPhuongThuongTru = xp.ID;
