-- =============================================
-- Function: FN_Delete_HopDongThinhGiang
-- Mô tả: Xóa thông tin hợp đồng thỉnh giảng theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_HopDongThinhGiang(
    p_HopDongThinhGiangID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM HopDongThinhGiang WHERE ID = p_HopDongThinhGiangID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM HopDongThinhGiang WHERE ID = p_HopDongThinhGiangID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_HopDongThinhGiangID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
