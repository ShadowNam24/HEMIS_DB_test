-- =============================================
-- Function: FN_Delete_HoiThaoHoiNghi
-- Mô tả: Xóa hội thảo/hội nghị theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_HoiThaoHoiNghi(
    p_ID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM HoiThaoHoiNghi WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM HoiThaoHoiNghi WHERE ID = p_ID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
