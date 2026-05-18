-- =============================================
-- Function: FN_Import_HoatDongTaiChinh
-- Mô tả: Import hoạt động tài chính (VII. HĐTC)
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_HoatDongTaiChinh(
    p_MaHoatDongTaiChinh INT,
    p_NamTaiChinh INT,
    p_KinhPhi DECIMAL(18,2) DEFAULT NULL,
    p_NoiDung TEXT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ID INT;
    v_Result VARCHAR(50);
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaHoatDongTaiChinh IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaHoatDongTaiChinh|Mã hoạt động tài chính không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_NamTaiChinh IS NULL THEN
        RETURN QUERY SELECT 'ERROR|NamTaiChinh|Năm tài chính không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: DM_HoatDongTaiChinh =====
    IF NOT EXISTS (SELECT 1 FROM DM_HoatDongTaiChinh WHERE Ma = p_MaHoatDongTaiChinh) THEN
        RETURN QUERY SELECT ('ERROR|MaHoatDongTaiChinh|Mã hoạt động tài chính ''' || p_MaHoatDongTaiChinh || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== UPSERT (theo MaHoatDongTaiChinh + NamTaiChinh) =====
    IF EXISTS (SELECT 1 FROM HoatDongTaiChinh WHERE MaHoatDongTaiChinh = p_MaHoatDongTaiChinh AND NamTaiChinh = p_NamTaiChinh) THEN
        UPDATE HoatDongTaiChinh SET
            KinhPhi = p_KinhPhi,
            NoiDung = p_NoiDung,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaHoatDongTaiChinh = p_MaHoatDongTaiChinh AND NamTaiChinh = p_NamTaiChinh;
        
        SELECT ID INTO v_ID FROM HoatDongTaiChinh WHERE MaHoatDongTaiChinh = p_MaHoatDongTaiChinh AND NamTaiChinh = p_NamTaiChinh;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO HoatDongTaiChinh (MaHoatDongTaiChinh, NamTaiChinh, KinhPhi, NoiDung)
        VALUES (p_MaHoatDongTaiChinh, p_NamTaiChinh, p_KinhPhi, p_NoiDung)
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
