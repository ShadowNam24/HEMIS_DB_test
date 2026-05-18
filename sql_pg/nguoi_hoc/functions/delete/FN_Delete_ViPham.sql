-- =============================================
-- Function: FN_Delete_ViPham
-- Mô tả: Xóa thông tin vi phạm theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_ViPham(
    p_ViPhamID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM ViPham WHERE ID = p_ViPhamID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM ViPham WHERE ID = p_ViPhamID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_ViPhamID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
