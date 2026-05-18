-- =============================================
-- Function: FN_Import_DanhSachNganh
-- Mô tả: Import thông tin danh sách ngành đào tạo
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_DanhSachNganh(
    p_MaNganhDaoTao VARCHAR(20),
    p_SoQDMoNganh VARCHAR(100),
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
    p_MaTrangThaiDaoTao INT DEFAULT 1
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayQDMoNganhDate DATE := NULL;
    v_NgayQDDoiTenNganhDate DATE := NULL;
    v_NgayQDDaoTaoTuXaDate DATE := NULL;
    v_ExportResult VARCHAR(20);
    v_DanhSachNganhID INT;
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaNganhDaoTao IS NULL OR TRIM(p_MaNganhDaoTao) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaNganhDaoTao|Mã ngành đào tạo không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_SoQDMoNganh IS NULL OR TRIM(p_SoQDMoNganh) = '' THEN
        RETURN QUERY SELECT 'ERROR|SoQDMoNganh|Số QĐ mở ngành không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: NganhDaoTao =====
    IF NOT EXISTS (SELECT 1 FROM DM_NganhDaoTao WHERE Ma = p_MaNganhDaoTao) THEN
        RETURN QUERY SELECT ('ERROR|MaNganhDaoTao|Mã ngành đào tạo ''' || p_MaNganhDaoTao || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== SAFE DATE CONVERSIONS =====
    IF p_NgayQDMoNganh IS NOT NULL AND TRIM(p_NgayQDMoNganh) != '' THEN
        BEGIN v_NgayQDMoNganhDate := TO_DATE(p_NgayQDMoNganh, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT 'ERROR|NgayQDMoNganh|Định dạng không hợp lệ'::VARCHAR(1000), NULL::INT; RETURN; END;
    END IF;
    
    IF p_NgayQDDoiTenNganh IS NOT NULL AND TRIM(p_NgayQDDoiTenNganh) != '' THEN
        BEGIN v_NgayQDDoiTenNganhDate := TO_DATE(p_NgayQDDoiTenNganh, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT 'ERROR|NgayQDDoiTenNganh|Định dạng không hợp lệ'::VARCHAR(1000), NULL::INT; RETURN; END;
    END IF;
    
    IF p_NgayQDDaoTaoTuXa IS NOT NULL AND TRIM(p_NgayQDDaoTaoTuXa) != '' THEN
        BEGIN v_NgayQDDaoTaoTuXaDate := TO_DATE(p_NgayQDDaoTaoTuXa, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT 'ERROR|NgayQDDaoTaoTuXa|Định dạng không hợp lệ'::VARCHAR(1000), NULL::INT; RETURN; END;
    END IF;
    
    -- ===== VALIDATE FK: MaDaoTaoChuyenNgu (optional) =====
    IF p_MaDaoTaoChuyenNgu IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_LuaChon WHERE Ma = p_MaDaoTaoChuyenNgu) THEN
            RETURN QUERY SELECT ('ERROR|MaDaoTaoChuyenNgu|Mã lựa chọn đạo tạo chuyên ngữ ' || p_MaDaoTaoChuyenNgu || ' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    -- ===== VALIDATE FK: MaUuTienDaoTaoNhanLuc (optional) =====
    IF p_MaUuTienDaoTaoNhanLuc IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_LuaChon WHERE Ma = p_MaUuTienDaoTaoNhanLuc) THEN
            RETURN QUERY SELECT ('ERROR|MaUuTienDaoTaoNhanLuc|Mã lựa chọn ưu tiên đào tạo nhân lực ' || p_MaUuTienDaoTaoNhanLuc || ' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM DanhSachNganh WHERE MaNganhDaoTao = p_MaNganhDaoTao) THEN
        UPDATE DanhSachNganh SET
            SoQDMoNganh = p_SoQDMoNganh,
            NgayQDMoNganh = v_NgayQDMoNganhDate,
            MaNganhMoLanDau = COALESCE(p_MaNganhMoLanDau, MaNganhMoLanDau),
            TenNganhMoLanDau = COALESCE(p_TenNganhMoLanDau, TenNganhMoLanDau),
            CoQuanBanHanh = p_CoQuanBanHanh,
            NguoiKy = p_NguoiKy,
            SoQDDoiTenNganh = COALESCE(p_SoQDDoiTenNganh, SoQDDoiTenNganh),
            NgayQDDoiTenNganh = COALESCE(v_NgayQDDoiTenNganhDate, NgayQDDoiTenNganh),
            MaDaoTaoChuyenNgu = p_MaDaoTaoChuyenNgu,
            NamBatDauDaoTao = COALESCE(p_NamBatDauDaoTao, NamBatDauDaoTao),
            MaQuyetDinhTuChu = p_MaQuyetDinhTuChu,
            MaTuChuMoNganh = p_MaTuChuMoNganh,
            KeHoachDTThacSiTienSi = p_KeHoachDTThacSiTienSi,
            NamTuyenSinhGanNhat = COALESCE(p_NamTuyenSinhGanNhat, NamTuyenSinhGanNhat),
            TongKeHoachDTChuan = p_TongKeHoachDTChuan,
            MaUuTienDaoTaoNhanLuc = p_MaUuTienDaoTaoNhanLuc,
            NamBatDauUuTien = p_NamBatDauUuTien,
            SoQDDaoTaoTuXa = p_SoQDDaoTaoTuXa,
            NgayQDDaoTaoTuXa = v_NgayQDDaoTaoTuXaDate,
            NamBatDauDaoTaoTuXa = p_NamBatDauDaoTaoTuXa,
            MaLienKetNuocNgoai = p_MaLienKetNuocNgoai,
            MaTrangThaiDaoTao = COALESCE(p_MaTrangThaiDaoTao, MaTrangThaiDaoTao),
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaNganhDaoTao = p_MaNganhDaoTao;
        
        SELECT ID INTO v_DanhSachNganhID FROM DanhSachNganh WHERE MaNganhDaoTao = p_MaNganhDaoTao;
        v_ExportResult := 'UPDATED';
    ELSE
        INSERT INTO DanhSachNganh (
            MaNganhDaoTao, SoQDMoNganh, NgayQDMoNganh, MaNganhMoLanDau, TenNganhMoLanDau,
            CoQuanBanHanh, NguoiKy, SoQDDoiTenNganh, NgayQDDoiTenNganh, MaDaoTaoChuyenNgu,
            NamBatDauDaoTao, MaQuyetDinhTuChu, MaTuChuMoNganh, KeHoachDTThacSiTienSi,
            NamTuyenSinhGanNhat, TongKeHoachDTChuan, MaUuTienDaoTaoNhanLuc, NamBatDauUuTien,
            SoQDDaoTaoTuXa, NgayQDDaoTaoTuXa, NamBatDauDaoTaoTuXa, MaLienKetNuocNgoai, MaTrangThaiDaoTao
        )
        VALUES (
            p_MaNganhDaoTao, p_SoQDMoNganh, v_NgayQDMoNganhDate, p_MaNganhMoLanDau, p_TenNganhMoLanDau,
            p_CoQuanBanHanh, p_NguoiKy, p_SoQDDoiTenNganh, v_NgayQDDoiTenNganhDate, p_MaDaoTaoChuyenNgu,
            p_NamBatDauDaoTao, p_MaQuyetDinhTuChu, p_MaTuChuMoNganh, p_KeHoachDTThacSiTienSi,
            p_NamTuyenSinhGanNhat, p_TongKeHoachDTChuan, p_MaUuTienDaoTaoNhanLuc, p_NamBatDauUuTien,
            p_SoQDDaoTaoTuXa, v_NgayQDDaoTaoTuXaDate, p_NamBatDauDaoTaoTuXa, p_MaLienKetNuocNgoai, p_MaTrangThaiDaoTao
        )
        RETURNING ID INTO v_DanhSachNganhID;
        v_ExportResult := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_DanhSachNganhID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
