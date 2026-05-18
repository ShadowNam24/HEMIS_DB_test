-- =============================================
-- Function: FN_Update_KhoaHoc
-- Mô tả: Cập nhật thông tin khóa học theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_KhoaHoc(
    p_ID INT,
    p_TuNam INT DEFAULT NULL,
    p_DenNam INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM KhoaHoc WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- Validate business rules
    IF p_DenNam IS NOT NULL AND p_TuNam IS NOT NULL AND p_DenNam < p_TuNam THEN
        RETURN QUERY SELECT 'ERROR|DenNam|Đến năm phải lớn hơn hoặc bằng từ năm'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    UPDATE KhoaHoc SET
        TuNam = COALESCE(p_TuNam, TuNam),
        DenNam = COALESCE(p_DenNam, DenNam),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN unique_violation THEN
        RETURN QUERY SELECT ('ERROR|unique_violation|Khóa học đã tồn tại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
