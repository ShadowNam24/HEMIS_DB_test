-- =============================================
-- Function: FN_Delete_DienBienLuong
-- Mô tả: Xóa thông tin diễn biến lương theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_DienBienLuong(
    p_DienBienLuongID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS(SELECT 1 FROM DienBienLuong WHERE ID = p_DienBienLuongID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM DienBienLuong WHERE ID = p_DienBienLuongID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_DienBienLuongID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
