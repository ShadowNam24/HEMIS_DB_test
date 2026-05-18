-- =============================================
-- Function: FN_Delete_KyLuat
-- Mô tả: Xóa thông tin kỷ luật theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_KyLuat(
    p_KyLuatID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM KyLuat WHERE ID = p_KyLuatID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM KyLuat WHERE ID = p_KyLuatID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_KyLuatID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
