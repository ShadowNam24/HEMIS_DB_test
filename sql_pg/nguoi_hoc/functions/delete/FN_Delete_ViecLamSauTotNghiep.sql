-- =============================================
-- Function: FN_Delete_ViecLamSauTotNghiep
-- Mô tả: Xóa thông tin việc làm sau tốt nghiệp theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_ViecLamSauTotNghiep(
    p_ViecLamID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM ViecLamSauTotNghiep WHERE ID = p_ViecLamID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM ViecLamSauTotNghiep WHERE ID = p_ViecLamID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_ViecLamID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
