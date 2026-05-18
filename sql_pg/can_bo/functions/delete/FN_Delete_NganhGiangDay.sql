-- =============================================
-- Function: FN_Delete_NganhGiangDay
-- Mô tả: Xóa thông tin ngành giảng dạy theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_NganhGiangDay(
    p_NganhGiangDayID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS(SELECT 1 FROM NganhGiangDay WHERE ID = p_NganhGiangDayID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM NganhGiangDay WHERE ID = p_NganhGiangDayID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_NganhGiangDayID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
