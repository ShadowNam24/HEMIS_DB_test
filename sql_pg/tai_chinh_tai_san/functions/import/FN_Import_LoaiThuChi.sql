-- =============================================
-- Function: FN_Import_LoaiThuChi
-- Mô tả: Import thông tin loại thu chi (I. LTC)
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_LoaiThuChi(
    p_MaLoaiThuChi VARCHAR(50),
    p_MaPhanLoai INT,
    p_TenLoaiThuChi VARCHAR(500),
    p_MoTa TEXT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ID INT;
    v_Result VARCHAR(50);
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaLoaiThuChi IS NULL OR TRIM(p_MaLoaiThuChi) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaLoaiThuChi|Mã loại thu chi không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaPhanLoai IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaPhanLoai|Mã phân loại không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_TenLoaiThuChi IS NULL OR TRIM(p_TenLoaiThuChi) = '' THEN
        RETURN QUERY SELECT 'ERROR|TenLoaiThuChi|Tên loại thu chi không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MoTa IS NULL OR TRIM(p_MoTa) = '' THEN
        RETURN QUERY SELECT 'ERROR|MoTa|Mô tả không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: DM_PhanLoaiThu =====
    IF NOT EXISTS (SELECT 1 FROM DM_PhanLoaiThu WHERE Ma = p_MaPhanLoai) THEN
        RETURN QUERY SELECT ('ERROR|MaPhanLoai|Mã phân loại ''' || p_MaPhanLoai || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM LoaiThuChi WHERE MaLoaiThuChi = p_MaLoaiThuChi) THEN
        UPDATE LoaiThuChi SET
            MaPhanLoai = p_MaPhanLoai,
            TenLoaiThuChi = p_TenLoaiThuChi,
            MoTa = p_MoTa,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaLoaiThuChi = p_MaLoaiThuChi;
        
        SELECT ID INTO v_ID FROM LoaiThuChi WHERE MaLoaiThuChi = p_MaLoaiThuChi;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO LoaiThuChi (MaLoaiThuChi, MaPhanLoai, TenLoaiThuChi, MoTa)
        VALUES (p_MaLoaiThuChi, p_MaPhanLoai, p_TenLoaiThuChi, p_MoTa)
        RETURNING ID INTO v_ID;
        v_Result := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_Result::VARCHAR(1000), v_ID;
EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
