-- =============================================
-- Function: FN_Import_TaiSanDonVi
-- Mô tả: Import tài sản đơn vị (V. TSDV)
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_TaiSanDonVi(
    p_MaLoaiTaiSan VARCHAR(50),
    p_TenLoaiTaiSan VARCHAR(500),
    p_NamTaiChinh INT,
    p_MoTa TEXT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ID INT;
    v_Result VARCHAR(50);
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaLoaiTaiSan IS NULL OR TRIM(p_MaLoaiTaiSan) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaLoaiTaiSan|Mã loại tài sản không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_TenLoaiTaiSan IS NULL OR TRIM(p_TenLoaiTaiSan) = '' THEN
        RETURN QUERY SELECT 'ERROR|TenLoaiTaiSan|Tên loại tài sản không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_NamTaiChinh IS NULL THEN
        RETURN QUERY SELECT 'ERROR|NamTaiChinh|Năm tài chính không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM TaiSanDonVi WHERE MaLoaiTaiSan = p_MaLoaiTaiSan) THEN
        UPDATE TaiSanDonVi SET
            TenLoaiTaiSan = p_TenLoaiTaiSan,
            MoTa = p_MoTa,
            NamTaiChinh = p_NamTaiChinh,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaLoaiTaiSan = p_MaLoaiTaiSan;
        
        SELECT ID INTO v_ID FROM TaiSanDonVi WHERE MaLoaiTaiSan = p_MaLoaiTaiSan;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO TaiSanDonVi (MaLoaiTaiSan, TenLoaiTaiSan, MoTa, NamTaiChinh)
        VALUES (p_MaLoaiTaiSan, p_TenLoaiTaiSan, p_MoTa, p_NamTaiChinh)
        RETURNING ID INTO v_ID;
        v_Result := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_Result::VARCHAR(1000), v_ID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
