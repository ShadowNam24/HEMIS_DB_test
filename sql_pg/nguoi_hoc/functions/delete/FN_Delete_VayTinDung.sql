-- =============================================
-- Function: FN_Delete_VayTinDung
-- Mô tả: Xóa thông tin vay tín dụng theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_VayTinDung(
    p_VayTinDungID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM VayTinDung WHERE ID = p_VayTinDungID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM VayTinDung WHERE ID = p_VayTinDungID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_VayTinDungID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
