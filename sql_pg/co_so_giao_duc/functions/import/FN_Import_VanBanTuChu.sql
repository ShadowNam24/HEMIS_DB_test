-- =============================================
-- Function: FN_Import_VanBanTuChu
-- Mô tả: Import thông tin văn bản triển khai thực hiện quyền tự chủ
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_VanBanTuChu(
    p_TenVanBan VARCHAR(500),
    p_MaLoaiVanBan VARCHAR(2),
    p_QuyetDinhBanHanh VARCHAR(100),
    p_NoiDungVanBan TEXT DEFAULT NULL,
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
    v_RecordID INT;
    v_Result VARCHAR(20);
BEGIN
    -- ===== VALIDATE REQUIRED FIELDS =====
    IF p_TenVanBan IS NULL OR TRIM(p_TenVanBan) = '' THEN
        RETURN QUERY SELECT 'ERROR|TenVanBan|Tên văn bản không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaLoaiVanBan IS NULL OR TRIM(p_MaLoaiVanBan) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaLoaiVanBan|Mã loại văn bản không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_QuyetDinhBanHanh IS NULL OR TRIM(p_QuyetDinhBanHanh) = '' THEN
        RETURN QUERY SELECT 'ERROR|QuyetDinhBanHanh|Quyết định ban hành không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE BUSINESS RULES =====
    IF p_DenNam IS NOT NULL AND p_TuNam IS NOT NULL AND p_DenNam < p_TuNam THEN
        RETURN QUERY SELECT 'ERROR|DenNam|Đến năm phải lớn hơn hoặc bằng từ năm'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FKs =====
    IF NOT EXISTS (SELECT 1 FROM DM_LoaiVanBan WHERE Ma = p_MaLoaiVanBan) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiVanBan|Mã loại văn bản ''' || p_MaLoaiVanBan || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaTrangThaiVanBan IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_TrangThaiVanBan WHERE Ma = p_MaTrangThaiVanBan) THEN
        RETURN QUERY SELECT ('ERROR|MaTrangThaiVanBan|Mã trạng thái văn bản ' || p_MaTrangThaiVanBan || ' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== DATE CONVERSIONS =====
    IF p_NgayBanHanhQuyetDinh IS NOT NULL AND TRIM(p_NgayBanHanhQuyetDinh) != '' THEN
        BEGIN
            v_NgayBanHanhQuyetDinhDate := TO_DATE(p_NgayBanHanhQuyetDinh, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayBanHanhQuyetDinh|Định dạng ngày ban hành không hợp lệ: ''' || p_NgayBanHanhQuyetDinh || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_NgayChuyenTrangThai IS NOT NULL AND TRIM(p_NgayChuyenTrangThai) != '' THEN
        BEGIN
            v_NgayChuyenTrangThaiDate := TO_DATE(p_NgayChuyenTrangThai, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayChuyenTrangThai|Định dạng ngày chuyển trạng thái không hợp lệ: ''' || p_NgayChuyenTrangThai || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    -- ===== UPSERT LOGIC =====
    IF EXISTS (SELECT 1 FROM VanBanTuChu WHERE QuyetDinhBanHanh = p_QuyetDinhBanHanh) THEN
        UPDATE VanBanTuChu SET
            TenVanBan = p_TenVanBan,
            MaLoaiVanBan = p_MaLoaiVanBan,
            NoiDungVanBan = p_NoiDungVanBan,
            CoQuanBanHanhQuyetDinh = p_CoQuanBanHanhQuyetDinh,
            NgayBanHanhQuyetDinh = v_NgayBanHanhQuyetDinhDate,
            MaTrangThaiVanBan = p_MaTrangThaiVanBan,
            NgayChuyenTrangThai = v_NgayChuyenTrangThaiDate,
            TuNam = p_TuNam,
            DenNam = p_DenNam,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE QuyetDinhBanHanh = p_QuyetDinhBanHanh;
        
        SELECT ID INTO v_RecordID FROM VanBanTuChu WHERE QuyetDinhBanHanh = p_QuyetDinhBanHanh;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO VanBanTuChu (
            TenVanBan, MaLoaiVanBan, NoiDungVanBan, QuyetDinhBanHanh, CoQuanBanHanhQuyetDinh,
            NgayBanHanhQuyetDinh, MaTrangThaiVanBan, NgayChuyenTrangThai, TuNam, DenNam
        ) VALUES (
            p_TenVanBan, p_MaLoaiVanBan, p_NoiDungVanBan, p_QuyetDinhBanHanh, p_CoQuanBanHanhQuyetDinh,
            v_NgayBanHanhQuyetDinhDate, p_MaTrangThaiVanBan, v_NgayChuyenTrangThaiDate, p_TuNam, p_DenNam
        )
        RETURNING ID INTO v_RecordID;
        v_Result := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_Result::VARCHAR(1000), v_RecordID;
EXCEPTION
    WHEN unique_violation THEN
        RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
