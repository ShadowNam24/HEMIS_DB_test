-- =============================================
-- Function: FN_Delete_GiaoDucTheChat
-- Mô tả: Xóa thông tin giáo dục thể chất theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_GiaoDucTheChat(
    p_GiaoDucTheChatID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM GiaoDucTheChat WHERE ID = p_GiaoDucTheChatID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM GiaoDucTheChat WHERE ID = p_GiaoDucTheChatID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_GiaoDucTheChatID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
