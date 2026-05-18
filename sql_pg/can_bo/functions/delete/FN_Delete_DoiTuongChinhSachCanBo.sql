-- =============================================
-- Function: FN_Delete_DoiTuongChinhSachCanBo
-- Mô tả: Xóa thông tin đối tượng chính sách của cán bộ theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_DoiTuongChinhSachCanBo(
    p_DoiTuongChinhSachCanBoID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS(SELECT 1 FROM DoiTuongChinhSachCanBo WHERE ID = p_DoiTuongChinhSachCanBoID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM DoiTuongChinhSachCanBo WHERE ID = p_DoiTuongChinhSachCanBoID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_DoiTuongChinhSachCanBoID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
