-- =============================================
-- Function: FN_Update_CoDongGopVon
-- Mô tả: Cập nhật thông tin cổ đông góp vốn theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_CoDongGopVon(
    p_ID INT,
    p_TenCaNhanToChuc VARCHAR(200) DEFAULT NULL,
    p_SoCCCD VARCHAR(20) DEFAULT NULL,
    p_DiaChi VARCHAR(500) DEFAULT NULL,
    p_TyLeGopVon DECIMAL(5,2) DEFAULT NULL,
    p_NgayGopVon VARCHAR(10) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayGopVonDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM CoDongGopVon WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- Validate TyLeGopVon
    IF p_TyLeGopVon IS NOT NULL AND (p_TyLeGopVon < 0 OR p_TyLeGopVon > 100) THEN
        RETURN QUERY SELECT ('ERROR|TyLeGopVon|Tỷ lệ góp vốn phải từ 0 đến 100')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_NgayGopVon IS NOT NULL AND TRIM(p_NgayGopVon) != '' THEN
        BEGIN
            v_NgayGopVonDate := TO_DATE(p_NgayGopVon, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayGopVon|Định dạng ngày góp vốn không hợp lệ')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    UPDATE CoDongGopVon SET
        TenCaNhanToChuc = COALESCE(p_TenCaNhanToChuc, TenCaNhanToChuc),
        SoCCCD = COALESCE(p_SoCCCD, SoCCCD),
        DiaChi = COALESCE(p_DiaChi, DiaChi),
        TyLeGopVon = COALESCE(p_TyLeGopVon, TyLeGopVon),
        NgayGopVon = COALESCE(v_NgayGopVonDate, NgayGopVon),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
