-- =============================================
-- Function: FN_Update_DanhSachNganh
-- Mô tả: Cập nhật thông tin danh sách ngành đào tạo theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_DanhSachNganh(
    p_DanhSachNganhID INT,
    p_MaNganhDaoTao VARCHAR(20) DEFAULT NULL,
    p_SoQDMoNganh VARCHAR(100) DEFAULT NULL,
    p_NgayQDMoNganh VARCHAR(10) DEFAULT NULL,
    p_MaNganhMoLanDau VARCHAR(20) DEFAULT NULL,
    p_TenNganhMoLanDau VARCHAR(500) DEFAULT NULL,
    p_CoQuanBanHanh VARCHAR(500) DEFAULT NULL,
    p_NguoiKy VARCHAR(200) DEFAULT NULL,
    p_SoQDDoiTenNganh VARCHAR(100) DEFAULT NULL,
    p_NgayQDDoiTenNganh VARCHAR(10) DEFAULT NULL,
    p_MaDaoTaoChuyenNgu INT DEFAULT NULL,
    p_NamBatDauDaoTao INT DEFAULT NULL,
    p_MaQuyetDinhTuChu VARCHAR(2) DEFAULT NULL,
    p_MaTuChuMoNganh VARCHAR(2) DEFAULT NULL,
    p_KeHoachDTThacSiTienSi INT DEFAULT NULL,
    p_NamTuyenSinhGanNhat INT DEFAULT NULL,
    p_TongKeHoachDTChuan INT DEFAULT NULL,
    p_MaUuTienDaoTaoNhanLuc INT DEFAULT NULL,
    p_NamBatDauUuTien INT DEFAULT NULL,
    p_SoQDDaoTaoTuXa VARCHAR(100) DEFAULT NULL,
    p_NgayQDDaoTaoTuXa VARCHAR(10) DEFAULT NULL,
    p_NamBatDauDaoTaoTuXa INT DEFAULT NULL,
    p_MaLienKetNuocNgoai INT DEFAULT NULL,
    p_MaTrangThaiDaoTao INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayQDMoNganhDate DATE := NULL;
    v_NgayQDDoiTenNganhDate DATE := NULL;
    v_NgayQDDaoTaoTuXaDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM DanhSachNganh WHERE ID = p_DanhSachNganhID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_NgayQDMoNganh IS NOT NULL AND p_NgayQDMoNganh != '' THEN
        v_NgayQDMoNganhDate := TO_DATE(p_NgayQDMoNganh, 'DD/MM/YYYY');
    END IF;
    
    IF p_NgayQDDoiTenNganh IS NOT NULL AND p_NgayQDDoiTenNganh != '' THEN
        v_NgayQDDoiTenNganhDate := TO_DATE(p_NgayQDDoiTenNganh, 'DD/MM/YYYY');
    END IF;
    
    IF p_NgayQDDaoTaoTuXa IS NOT NULL AND p_NgayQDDaoTaoTuXa != '' THEN
        v_NgayQDDaoTaoTuXaDate := TO_DATE(p_NgayQDDaoTaoTuXa, 'DD/MM/YYYY');
    END IF;

    -- Validate FK: MaNganhDaoTao
    IF p_MaNganhDaoTao IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_NganhDaoTao WHERE Ma = p_MaNganhDaoTao) THEN
            RETURN QUERY SELECT ('ERROR|MaNganhDaoTao|Mã ngành đào tạo ' || p_MaNganhDaoTao || ' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;

    -- Validate FK: MaDaoTaoChuyenNgu
    IF p_MaDaoTaoChuyenNgu IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_LuaChon WHERE Ma = p_MaDaoTaoChuyenNgu) THEN
            RETURN QUERY SELECT ('ERROR|MaDaoTaoChuyenNgu|Mã lựa chọn đạo tạo chuyên ngữ ' || p_MaDaoTaoChuyenNgu || ' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;

    -- Validate FK: MaUuTienDaoTaoNhanLuc 
    IF p_MaUuTienDaoTaoNhanLuc IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_LuaChon WHERE Ma = p_MaUuTienDaoTaoNhanLuc) THEN
            RETURN QUERY SELECT ('ERROR|MaUuTienDaoTaoNhanLuc|Mã lựa chọn ưu tiên đào tạo nhân lực ' || p_MaUuTienDaoTaoNhanLuc || ' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;

    UPDATE DanhSachNganh SET
        MaNganhDaoTao = COALESCE(p_MaNganhDaoTao, MaNganhDaoTao),
        SoQDMoNganh = COALESCE(p_SoQDMoNganh, SoQDMoNganh),
        NgayQDMoNganh = COALESCE(v_NgayQDMoNganhDate, NgayQDMoNganh),
        MaNganhMoLanDau = COALESCE(p_MaNganhMoLanDau, MaNganhMoLanDau),
        TenNganhMoLanDau = COALESCE(p_TenNganhMoLanDau, TenNganhMoLanDau),
        CoQuanBanHanh = COALESCE(p_CoQuanBanHanh, CoQuanBanHanh),
        NguoiKy = COALESCE(p_NguoiKy, NguoiKy),
        SoQDDoiTenNganh = COALESCE(p_SoQDDoiTenNganh, SoQDDoiTenNganh),
        NgayQDDoiTenNganh = COALESCE(v_NgayQDDoiTenNganhDate, NgayQDDoiTenNganh),
        MaDaoTaoChuyenNgu = COALESCE(p_MaDaoTaoChuyenNgu, MaDaoTaoChuyenNgu),
        NamBatDauDaoTao = COALESCE(p_NamBatDauDaoTao, NamBatDauDaoTao),
        MaQuyetDinhTuChu = COALESCE(p_MaQuyetDinhTuChu, MaQuyetDinhTuChu),
        MaTuChuMoNganh = COALESCE(p_MaTuChuMoNganh, MaTuChuMoNganh),
        KeHoachDTThacSiTienSi = COALESCE(p_KeHoachDTThacSiTienSi, KeHoachDTThacSiTienSi),
        NamTuyenSinhGanNhat = COALESCE(p_NamTuyenSinhGanNhat, NamTuyenSinhGanNhat),
        TongKeHoachDTChuan = COALESCE(p_TongKeHoachDTChuan, TongKeHoachDTChuan),
        MaUuTienDaoTaoNhanLuc = COALESCE(p_MaUuTienDaoTaoNhanLuc, MaUuTienDaoTaoNhanLuc),
        NamBatDauUuTien = COALESCE(p_NamBatDauUuTien, NamBatDauUuTien),
        SoQDDaoTaoTuXa = COALESCE(p_SoQDDaoTaoTuXa, SoQDDaoTaoTuXa),
        NgayQDDaoTaoTuXa = COALESCE(v_NgayQDDaoTaoTuXaDate, NgayQDDaoTaoTuXa),
        NamBatDauDaoTaoTuXa = COALESCE(p_NamBatDauDaoTaoTuXa, NamBatDauDaoTaoTuXa),
        MaLienKetNuocNgoai = COALESCE(p_MaLienKetNuocNgoai, MaLienKetNuocNgoai),
        MaTrangThaiDaoTao = COALESCE(p_MaTrangThaiDaoTao, MaTrangThaiDaoTao),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_DanhSachNganhID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_DanhSachNganhID;
EXCEPTION
    WHEN unique_violation THEN
        RETURN QUERY SELECT ('ERROR|unique|Vi phạm ràng buộc duy nhất: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
