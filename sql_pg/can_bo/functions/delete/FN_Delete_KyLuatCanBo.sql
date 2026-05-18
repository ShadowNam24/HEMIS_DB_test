-- =============================================
-- Function: FN_Delete_KyLuatCanBo
-- Mô tả: Xóa thông tin kỷ luật cán bộ theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_KyLuatCanBo(
    p_KyLuatCanBoID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS(SELECT 1 FROM KyLuatCanBo WHERE ID = p_KyLuatCanBoID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM KyLuatCanBo WHERE ID = p_KyLuatCanBoID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_KyLuatCanBoID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
