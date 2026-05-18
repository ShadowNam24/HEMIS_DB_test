-- =============================================
-- Function: FN_Delete_ChucDanhKhoaHocCanBo
-- Mô tả: Xóa thông tin chức danh khoa học của cán bộ theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_ChucDanhKhoaHocCanBo(
    p_ChucDanhKhoaHocCanBoID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS(SELECT 1 FROM ChucDanhKhoaHocCanBo WHERE ID = p_ChucDanhKhoaHocCanBoID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM ChucDanhKhoaHocCanBo WHERE ID = p_ChucDanhKhoaHocCanBoID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_ChucDanhKhoaHocCanBoID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
