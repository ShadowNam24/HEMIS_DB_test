-- =============================================
-- Function: FN_Delete_BoiDuongTapHuan
-- Mô tả: Xóa thông tin khóa bồi dưỡng tập huấn theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_BoiDuongTapHuan(
    p_BoiDuongTapHuanID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS(SELECT 1 FROM BoiDuongTapHuan WHERE ID = p_BoiDuongTapHuanID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM BoiDuongTapHuan WHERE ID = p_BoiDuongTapHuanID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_BoiDuongTapHuanID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
