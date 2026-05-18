-- =============================================
-- Function: FN_Delete_HocTapHocVien
-- Mô tả: Xóa thông tin học tập học viên cao học theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_HocTapHocVien(
    p_HocTapHVID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM HocTapHocVien WHERE ID = p_HocTapHVID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM HocTapHocVien WHERE ID = p_HocTapHVID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_HocTapHVID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
