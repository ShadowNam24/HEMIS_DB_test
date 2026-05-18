-- =============================================
-- Function: FN_Delete_DonViThinhGiang
-- Mô tả: Xóa thông tin đơn vị thỉnh giảng theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_DonViThinhGiang(
    p_DonViThinhGiangID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS(SELECT 1 FROM DonViThinhGiang WHERE ID = p_DonViThinhGiangID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM DonViThinhGiang WHERE ID = p_DonViThinhGiangID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_DonViThinhGiangID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
