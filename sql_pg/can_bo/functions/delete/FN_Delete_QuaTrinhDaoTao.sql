-- =============================================
-- Function: FN_Delete_QuaTrinhDaoTao
-- Mô tả: Xóa thông tin quá trình đào tạo theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_QuaTrinhDaoTao(
    p_QuaTrinhDaoTaoID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM QuaTrinhDaoTao WHERE ID = p_QuaTrinhDaoTaoID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM QuaTrinhDaoTao WHERE ID = p_QuaTrinhDaoTaoID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_QuaTrinhDaoTaoID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
