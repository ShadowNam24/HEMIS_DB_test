-- =============================================
-- Function: FN_Delete_GiaoVienQPAN
-- Mô tả: Xóa thông tin giảng viên quốc phòng an ninh theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_GiaoVienQPAN(
    p_GiaoVienQPANID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS(SELECT 1 FROM GiaoVienQPAN WHERE ID = p_GiaoVienQPANID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM GiaoVienQPAN WHERE ID = p_GiaoVienQPANID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_GiaoVienQPANID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
