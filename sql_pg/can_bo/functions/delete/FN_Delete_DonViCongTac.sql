-- =============================================
-- Function: FN_Delete_DonViCongTac
-- Mô tả: Xóa thông tin đơn vị công tác theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_DonViCongTac(
    p_DonViCongTacID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM DonViCongTac WHERE ID = p_DonViCongTacID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM DonViCongTac WHERE ID = p_DonViCongTacID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_DonViCongTacID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
