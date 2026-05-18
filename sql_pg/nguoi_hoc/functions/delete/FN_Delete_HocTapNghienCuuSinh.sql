-- =============================================
-- Function: FN_Delete_HocTapNghienCuuSinh
-- Mô tả: Xóa thông tin học tập nghiên cứu sinh theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_HocTapNghienCuuSinh(
    p_HocTapNCSID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM HocTapNghienCuuSinh WHERE ID = p_HocTapNCSID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM HocTapNghienCuuSinh WHERE ID = p_HocTapNCSID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_HocTapNCSID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
