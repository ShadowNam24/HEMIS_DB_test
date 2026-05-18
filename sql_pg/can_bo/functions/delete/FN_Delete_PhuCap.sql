-- =============================================
-- Function: FN_Delete_PhuCap
-- Mô tả: Xóa thông tin phụ cấp cán bộ theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_PhuCap(
    p_PhuCapID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM PhuCap WHERE ID = p_PhuCapID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM PhuCap WHERE ID = p_PhuCapID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_PhuCapID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
