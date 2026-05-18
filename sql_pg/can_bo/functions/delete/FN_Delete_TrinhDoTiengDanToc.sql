-- =============================================
-- Function: FN_Delete_TrinhDoTiengDanToc
-- Mô tả: Xóa thông tin trình độ tiếng dân tộc theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_TrinhDoTiengDanToc(
    p_TrinhDoTiengDanTocID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM TrinhDoTiengDanToc WHERE ID = p_TrinhDoTiengDanTocID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM TrinhDoTiengDanToc WHERE ID = p_TrinhDoTiengDanTocID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_TrinhDoTiengDanTocID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
