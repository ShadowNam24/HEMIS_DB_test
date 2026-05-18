-- =============================================
-- Function: FN_Update_VanBanTuChu
-- Mô tả: Cập nhật thông tin văn bản tự chủ theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_VanBanTuChu(
    p_ID INT,
    p_TenVanBan VARCHAR(500) DEFAULT NULL,
    p_MaLoaiVanBan VARCHAR(2) DEFAULT NULL,
    p_NoiDungVanBan TEXT DEFAULT NULL,
    p_QuyetDinhBanHanh VARCHAR(100) DEFAULT NULL,
    p_CoQuanBanHanhQuyetDinh VARCHAR(500) DEFAULT NULL,
    p_NgayBanHanhQuyetDinh VARCHAR(10) DEFAULT NULL,
    p_MaTrangThaiVanBan INT DEFAULT NULL,
    p_NgayChuyenTrangThai VARCHAR(10) DEFAULT NULL,
    p_TuNam INT DEFAULT NULL,
    p_DenNam INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayBanHanhQuyetDinhDate DATE := NULL;
    v_NgayChuyenTrangThaiDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM VanBanTuChu WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- Validate FKs
    IF p_MaLoaiVanBan IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_LoaiVanBan WHERE Ma = p_MaLoaiVanBan) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiVanBan|Mã loại văn bản ''' || p_MaLoaiVanBan || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_MaTrangThaiVanBan IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_TrangThaiVanBan WHERE Ma = p_MaTrangThaiVanBan) THEN
        RETURN QUERY SELECT ('ERROR|MaTrangThaiVanBan|Mã trạng thái văn bản ' || p_MaTrangThaiVanBan || ' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- Validate business rules
    IF p_DenNam IS NOT NULL AND p_TuNam IS NOT NULL AND p_DenNam < p_TuNam THEN
        RETURN QUERY SELECT 'ERROR|DenNam|Đến năm phải lớn hơn hoặc bằng từ năm'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_NgayBanHanhQuyetDinh IS NOT NULL AND p_NgayBanHanhQuyetDinh != '' THEN
        BEGIN
            v_NgayBanHanhQuyetDinhDate := TO_DATE(p_NgayBanHanhQuyetDinh, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayBanHanhQuyetDinh|Định dạng ngày ban hành không hợp lệ: ''' || p_NgayBanHanhQuyetDinh || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_NgayChuyenTrangThai IS NOT NULL AND p_NgayChuyenTrangThai != '' THEN
        BEGIN
            v_NgayChuyenTrangThaiDate := TO_DATE(p_NgayChuyenTrangThai, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayChuyenTrangThai|Định dạng ngày chuyển trạng thái không hợp lệ: ''' || p_NgayChuyenTrangThai || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    UPDATE VanBanTuChu SET
        TenVanBan = COALESCE(p_TenVanBan, TenVanBan),
        MaLoaiVanBan = COALESCE(p_MaLoaiVanBan, MaLoaiVanBan),
        NoiDungVanBan = COALESCE(p_NoiDungVanBan, NoiDungVanBan),
        QuyetDinhBanHanh = COALESCE(p_QuyetDinhBanHanh, QuyetDinhBanHanh),
        CoQuanBanHanhQuyetDinh = COALESCE(p_CoQuanBanHanhQuyetDinh, CoQuanBanHanhQuyetDinh),
        NgayBanHanhQuyetDinh = COALESCE(v_NgayBanHanhQuyetDinhDate, NgayBanHanhQuyetDinh),
        MaTrangThaiVanBan = COALESCE(p_MaTrangThaiVanBan, MaTrangThaiVanBan),
        NgayChuyenTrangThai = COALESCE(v_NgayChuyenTrangThaiDate, NgayChuyenTrangThai),
        TuNam = COALESCE(p_TuNam, TuNam),
        DenNam = COALESCE(p_DenNam, DenNam),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
