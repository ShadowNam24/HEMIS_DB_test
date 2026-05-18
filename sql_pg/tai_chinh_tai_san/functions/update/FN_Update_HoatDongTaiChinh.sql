-- =============================================
-- Function: FN_Update_HoatDongTaiChinh
-- Mô tả: Cập nhật hoạt động tài chính theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_HoatDongTaiChinh(
    p_ID INT,
    p_MaHoatDongTaiChinh INT DEFAULT NULL,
    p_NamTaiChinh INT DEFAULT NULL,
    p_KinhPhi DECIMAL(18,2) DEFAULT NULL,
    p_NoiDung TEXT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF p_ID IS NULL THEN
        RETURN QUERY SELECT 'ERROR|ID|ID không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF NOT EXISTS (SELECT 1 FROM HoatDongTaiChinh WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'ERROR|ID|Không tìm thấy bản ghi'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaHoatDongTaiChinh IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_HoatDongTaiChinh WHERE Ma = p_MaHoatDongTaiChinh) THEN
            RETURN QUERY SELECT ('ERROR|MaHoatDongTaiChinh|Không tìm thấy hoạt động tài chính với mã: ' || p_MaHoatDongTaiChinh)::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    UPDATE HoatDongTaiChinh SET
        MaHoatDongTaiChinh = COALESCE(p_MaHoatDongTaiChinh, MaHoatDongTaiChinh),
        NamTaiChinh = COALESCE(p_NamTaiChinh, NamTaiChinh),
        KinhPhi = COALESCE(p_KinhPhi, KinhPhi),
        NoiDung = COALESCE(p_NoiDung, NoiDung),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;
    
    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
