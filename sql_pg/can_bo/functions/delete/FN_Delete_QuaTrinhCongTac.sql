-- =============================================
-- Function: FN_Delete_QuaTrinhCongTac
-- Mô tả: Xóa thông tin quá trình công tác theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_QuaTrinhCongTac(
    p_QuaTrinhCongTacID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS(SELECT 1 FROM QuaTrinhCongTac WHERE ID = p_QuaTrinhCongTacID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM QuaTrinhCongTac WHERE ID = p_QuaTrinhCongTacID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_QuaTrinhCongTacID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
