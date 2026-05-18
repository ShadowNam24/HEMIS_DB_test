-- =============================================
-- Function: FN_Delete_HopDongLaoDong
-- Mô tả: Xóa thông tin hợp đồng lao động theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_HopDongLaoDong(
    p_HopDongLaoDongID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS(SELECT 1 FROM HopDongLaoDong WHERE ID = p_HopDongLaoDongID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM HopDongLaoDong WHERE ID = p_HopDongLaoDongID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_HopDongLaoDongID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
