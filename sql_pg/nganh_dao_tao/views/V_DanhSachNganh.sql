-- =============================================
-- View: V_DanhSachNganh
-- Mô tả: Hiển thị thông tin danh sách ngành đào tạo (Phần I)
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_DanhSachNganh AS
SELECT 
    dsn.ID,
    dsn.MaNganhDaoTao,
    dsn.SoQDMoNganh,
    TO_CHAR(dsn.NgayQDMoNganh, 'DD/MM/YYYY') AS NgayQDMoNganh,
    dsn.MaNganhMoLanDau,
    dsn.TenNganhMoLanDau,
    dsn.CoQuanBanHanh,
    dsn.NguoiKy,
    dsn.SoQDDoiTenNganh,
    TO_CHAR(dsn.NgayQDDoiTenNganh, 'DD/MM/YYYY') AS NgayQDDoiTenNganh,
    dtcn.Ten AS DaoTaoChuyenNgu,
    dsn.NamBatDauDaoTao,
    qdtc.Ten AS QuyetDinhTuChu,
    tcmn.Ten AS TuChuMoNganh,
    dsn.KeHoachDTThacSiTienSi,
    dsn.NamTuyenSinhGanNhat,
    dsn.TongKeHoachDTChuan,
    utdt.Ten AS UuTienDaoTaoNhanLuc,
    dsn.NamBatDauUuTien,
    dsn.SoQDDaoTaoTuXa,
    TO_CHAR(dsn.NgayQDDaoTaoTuXa, 'DD/MM/YYYY') AS NgayQDDaoTaoTuXa,
    dsn.NamBatDauDaoTaoTuXa,
    lknn.Ten AS LienKetNuocNgoai,
    ttdt.TenTrangThai AS TrangThaiDaoTao
FROM DanhSachNganh dsn
LEFT JOIN DM_LuaChon dtcn ON dsn.MaDaoTaoChuyenNgu = dtcn.Ma
LEFT JOIN DM_QuyetDinhTuChu qdtc ON dsn.MaQuyetDinhTuChu = qdtc.Ma
LEFT JOIN DM_TuChuMoNganh tcmn ON dsn.MaTuChuMoNganh = tcmn.Ma
LEFT JOIN DM_LuaChon utdt ON dsn.MaUuTienDaoTaoNhanLuc = utdt.Ma
LEFT JOIN DM_LuaChon lknn ON dsn.MaLienKetNuocNgoai = lknn.Ma
LEFT JOIN DM_TrangThaiDaoTao ttdt ON dsn.MaTrangThaiDaoTao = ttdt.Ma;
