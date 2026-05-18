-- =============================================
-- Function: FN_Delete_LinhVucNghienCuuCanBo
-- Mô tả: Xóa thông tin lĩnh vực nghiên cứu của cán bộ theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_LinhVucNghienCuuCanBo(
    p_LinhVucNghienCuuCanBoID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS(SELECT 1 FROM LinhVucNghienCuuCanBo WHERE ID = p_LinhVucNghienCuuCanBoID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM LinhVucNghienCuuCanBo WHERE ID = p_LinhVucNghienCuuCanBoID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_LinhVucNghienCuuCanBoID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
