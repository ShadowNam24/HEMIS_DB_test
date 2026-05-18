-- =============================================
-- Function: FN_Delete_ToChucHopTacDoanhNghiep
-- Mô tả: Xóa thông tin tổ chức hợp tác doanh nghiệp theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_ToChucHopTacDoanhNghiep(
    p_ToChucHopTacID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM ToChucHopTacDoanhNghiep WHERE ID = p_ToChucHopTacID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM ToChucHopTacDoanhNghiep WHERE ID = p_ToChucHopTacID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_ToChucHopTacID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
