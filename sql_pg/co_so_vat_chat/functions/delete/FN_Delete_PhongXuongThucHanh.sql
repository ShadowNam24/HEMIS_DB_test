-- =============================================
-- Function: FN_Delete_PhongXuongThucHanh
-- Mô tả: Xóa thông tin phòng/xưởng thực hành theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_PhongXuongThucHanh(
    p_ID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM PhongXuongThucHanh WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM PhongXuongThucHanh WHERE ID = p_ID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_ID;
END;
$$ LANGUAGE plpgsql;
