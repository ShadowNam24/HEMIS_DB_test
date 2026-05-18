-- =============================================
-- Function: FN_Import_KhoanTrichLapQuy
-- Mô tả: Import khoản trích lập quỹ (IV. KCL)
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_KhoanTrichLapQuy(
    p_MaKhoanTrichLap VARCHAR(50),
    p_TenKhoanTrichLapQuy VARCHAR(500),
    p_NamTaiChinh INT,
    p_SoTien DECIMAL(18,2)
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ID INT;
    v_Result VARCHAR(50);
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaKhoanTrichLap IS NULL OR TRIM(p_MaKhoanTrichLap) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaKhoanTrichLap|Mã khoản trích lập quỹ không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_TenKhoanTrichLapQuy IS NULL OR TRIM(p_TenKhoanTrichLapQuy) = '' THEN
        RETURN QUERY SELECT 'ERROR|TenKhoanTrichLapQuy|Tên khoản trích lập quỹ không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_NamTaiChinh IS NULL THEN
        RETURN QUERY SELECT 'ERROR|NamTaiChinh|Năm tài chính không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_SoTien IS NULL THEN
        RETURN QUERY SELECT 'ERROR|SoTien|Số tiền không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM KhoanTrichLapQuy WHERE MaKhoanTrichLap = p_MaKhoanTrichLap) THEN
        UPDATE KhoanTrichLapQuy SET
            TenKhoanTrichLapQuy = p_TenKhoanTrichLapQuy,
            NamTaiChinh = p_NamTaiChinh,
            SoTien = p_SoTien,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaKhoanTrichLap = p_MaKhoanTrichLap;
        
        SELECT ID INTO v_ID FROM KhoanTrichLapQuy WHERE MaKhoanTrichLap = p_MaKhoanTrichLap;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO KhoanTrichLapQuy (MaKhoanTrichLap, TenKhoanTrichLapQuy, NamTaiChinh, SoTien)
        VALUES (p_MaKhoanTrichLap, p_TenKhoanTrichLapQuy, p_NamTaiChinh, p_SoTien)
        RETURNING ID INTO v_ID;
        v_Result := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_Result::VARCHAR(1000), v_ID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
