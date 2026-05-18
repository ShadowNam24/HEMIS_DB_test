-- =============================================
-- View: V_CanBo
-- Mô tả: Hiển thị thông tin chung cán bộ
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_CanBo AS
SELECT 
    cb.ID,
    cb.Ho,
    cb.Ten,
    TO_CHAR(cb.NgaySinh, 'DD/MM/YYYY') AS NgaySinh,
    cb.SoCCCD,
    cb.MaCanBo,
    qt.TenNuoc AS QuocTich,
    gt.TenGioiTinh AS GioiTinh,
    cv.TenChucVu AS ChucVuCongTac,
    cdkh.TenChucDanh AS ChucDanhKhoaHoc,
    tddt.TenTrinhDo AS TrinhDoDaoTao,
    cb.MaChuyenMonDaoTao AS ChuyenMonDaoTao,
    CASE WHEN cb.BacSiChuyenKhoaI = TRUE THEN 'Có' ELSE 'Không' END AS BacSiChuyenKhoaI,
    CASE WHEN cb.BacSiChuyenKhoaII = TRUE THEN 'Có' ELSE 'Không' END AS BacSiChuyenKhoaII,
    cb.SoSoBaoHiem,
    ttp.TenTinhThanhPho AS TinhCuTru,
    xp.TenXaPhuong AS XaPhuongCuTru,
    cb.Email,
    cb.DienThoai,
    dtoc.TenDanToc AS DanToc,
    tg.TenTonGiao AS TonGiao,
    ttcb.TenTrangThai AS TrangThaiLamViec,
    TO_CHAR(cb.NgayChuyenTrangThai, 'DD/MM/YYYY') AS NgayChuyenTrangThai,
    cb.SoQDTrangThai,
    TO_CHAR(cb.NgayQDTrangThai, 'DD/MM/YYYY') AS NgayQDTrangThai,
    cb.HinhThucChuyenDen,
    TO_CHAR(cb.NgayKetThucTamNghi, 'DD/MM/YYYY') AS NgayKetThucTamNghi,
    cdnn.TenChucDanh AS ChucDanhNgheNghiep,
    cdgv.TenChucDanh AS ChucDanhGiangVien,
    cdnckh.TenChucDanh AS ChucDanhNghienCuuKH,
    ngach.TenNgach AS Ngach,
    cb.CoQuanCongTac,
    nn.TenNgoaiNgu AS NgoaiNgu,
    knlnn.TenBac AS KhungNangLucNgoaiNgu,
    TO_CHAR(cb.NgayTuyenDung, 'DD/MM/YYYY') AS NgayTuyenDung,
    tdllct.TenTrinhDo AS TrinhDoLyLuanChinhTri,
    tdqlnn.TenTrinhDo AS TrinhDoQuanLyNhaNuoc,
    tdth.TenTrinhDo AS TrinhDoTinHoc,
    CASE WHEN cb.ChungChiSuPhamGV = TRUE THEN 'Có' ELSE 'Không' END AS ChungChiSuPhamGV,
    TO_CHAR(cb.NgayVaoDang, 'DD/MM/YYYY') AS NgayVaoDang,
    TO_CHAR(cb.NgayVaoDangChinhThuc, 'DD/MM/YYYY') AS NgayVaoDangChinhThuc,
    TO_CHAR(cb.NgayNhapNgu, 'DD/MM/YYYY') AS NgayNhapNgu,
    TO_CHAR(cb.NgayXuatNgu, 'DD/MM/YYYY') AS NgayXuatNgu,
    htb.TenHang AS HangThuongBinh,
    hgdcs.TenLoaiHo AS HoGiaDinhChinhSach,
    CASE WHEN cb.LaCongChuc = TRUE THEN 'Có' ELSE 'Không' END AS LaCongChuc,
    CASE WHEN cb.LaVienChuc = TRUE THEN 'Có' ELSE 'Không' END AS LaVienChuc,
    CASE WHEN cb.CoDayMacLenin = TRUE THEN 'Có' ELSE 'Không' END AS CoDayMacLenin,
    CASE WHEN cb.CoDaySuPham = TRUE THEN 'Có' ELSE 'Không' END AS CoDaySuPham,
    cb.SoGiayPhepLaoDong,
    TO_CHAR(cb.GiayPhepTuNgay, 'DD/MM/YYYY') AS GiayPhepTuNgay,
    TO_CHAR(cb.GiayPhepDenNgay, 'DD/MM/YYYY') AS GiayPhepDenNgay,
    cb.NganhThamGiaDTTX,
    cb.ThoiGianHoTroDTTX,
    cb.ThoiGianThamGiaDTTXTuan,
    cb.ThamNienCongTac,
    cb.TenDoanhNghiepThinhGiang,
    cb.DiaChiHoTroDTTX,
    cb.KinhNghiemGiangDay,
    CASE WHEN cb.DapUngThongTu03 = TRUE THEN 'Có' ELSE 'Không' END AS DapUngThongTu03,
    CASE WHEN cb.CoChoLamViecRieng = TRUE THEN 'Có' ELSE 'Không' END AS CoChoLamViecRieng,
    cb.TenNganhVanBang
FROM CanBo cb
LEFT JOIN DM_QuocTich qt ON cb.MaQuocTich = qt.Ma
LEFT JOIN DM_GioiTinh gt ON cb.MaGioiTinh = gt.Ma
LEFT JOIN DM_ChucVu cv ON cb.MaChucVu = cv.Ma
LEFT JOIN DM_ChucDanhKhoaHoc cdkh ON cb.MaChucDanhKhoaHoc = cdkh.Ma
LEFT JOIN DM_TrinhDoDaoTao tddt ON cb.MaTrinhDoDaoTao = tddt.Ma
LEFT JOIN DM_TinhThanhPho ttp ON cb.MaTinhCuTru = ttp.ID
LEFT JOIN DM_XaPhuong xp ON cb.MaXaPhuongCuTru = xp.ID
LEFT JOIN DM_DanToc dtoc ON cb.MaDanToc = dtoc.Ma
LEFT JOIN DM_TonGiao tg ON cb.MaTonGiao = tg.Ma
LEFT JOIN DM_TrangThaiCanBo ttcb ON cb.MaTrangThaiCanBo = ttcb.Ma
LEFT JOIN DM_ChucDanhNgheNghiep cdnn ON cb.MaChucDanhNgheNghiep = cdnn.Ma
LEFT JOIN DM_ChucDanhGiangVien cdgv ON cb.MaChucDanhGiangVien = cdgv.Ma
LEFT JOIN DM_ChucDanhNghienCuuKhoaHoc cdnckh ON cb.MaChucDanhNghienCuuKH = cdnckh.Ma
LEFT JOIN DM_Ngach ngach ON cb.MaNgach = ngach.Ma
LEFT JOIN DM_NgoaiNgu nn ON cb.MaNgoaiNgu = nn.Ma
LEFT JOIN DM_KhungNangLucNgoaiNgu knlnn ON cb.MaKhungNangLucNN = knlnn.Ma
LEFT JOIN DM_TrinhDoLyLuanChinhTri tdllct ON cb.MaTrinhDoLLCT = tdllct.Ma
LEFT JOIN DM_TrinhDoQuanLyNhaNuoc tdqlnn ON cb.MaTrinhDoQLNN = tdqlnn.Ma
LEFT JOIN DM_TrinhDoTinHoc tdth ON cb.MaTrinhDoTinHoc = tdth.Ma
LEFT JOIN DM_HangThuongBinh htb ON cb.MaHangThuongBinh = htb.Ma
LEFT JOIN DM_HoGiaDinhChinhSach hgdcs ON cb.MaHoGiaDinhChinhSach = hgdcs.Ma;
