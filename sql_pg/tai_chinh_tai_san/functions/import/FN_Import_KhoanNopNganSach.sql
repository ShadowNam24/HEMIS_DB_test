-- =============================================
-- Function: FN_Import_KhoanNopNganSach
-- Mô tả: Import khoản nộp ngân sách (III. KNNS)
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_KhoanNopNganSach(
    p_MaKhoanNop VARCHAR(50),
    p_TenKhoanNopNganSach VARCHAR(500),
    p_SoTien DECIMAL(18,2),
    p_NamTaiChinh INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ID INT;
    v_Result VARCHAR(50);
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaKhoanNop IS NULL OR TRIM(p_MaKhoanNop) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaKhoanNop|Mã khoản nộp không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_TenKhoanNopNganSach IS NULL OR TRIM(p_TenKhoanNopNganSach) = '' THEN
        RETURN QUERY SELECT 'ERROR|TenKhoanNopNganSach|Tên khoản nộp ngân sách không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_SoTien IS NULL THEN
        RETURN QUERY SELECT 'ERROR|SoTien|Số tiền không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_NamTaiChinh IS NULL THEN
        RETURN QUERY SELECT 'ERROR|NamTaiChinh|Năm tài chính không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM KhoanNopNganSach WHERE MaKhoanNop = p_MaKhoanNop) THEN
        UPDATE KhoanNopNganSach SET
            TenKhoanNopNganSach = p_TenKhoanNopNganSach,
            SoTien = p_SoTien,
            NamTaiChinh = p_NamTaiChinh,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaKhoanNop = p_MaKhoanNop;
        
        SELECT ID INTO v_ID FROM KhoanNopNganSach WHERE MaKhoanNop = p_MaKhoanNop;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO KhoanNopNganSach (MaKhoanNop, TenKhoanNopNganSach, SoTien, NamTaiChinh)
        VALUES (p_MaKhoanNop, p_TenKhoanNopNganSach, p_SoTien, p_NamTaiChinh)
        RETURNING ID INTO v_ID;
        v_Result := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_Result::VARCHAR(1000), v_ID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
