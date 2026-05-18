-- =============================================
-- Function: FN_Delete_KhenThuongCanBo
-- Mô tả: Xóa thông tin khen thưởng cán bộ theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_KhenThuongCanBo(
    p_KhenThuongCanBoID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM KhenThuongCanBo WHERE ID = p_KhenThuongCanBoID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM KhenThuongCanBo WHERE ID = p_KhenThuongCanBoID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_KhenThuongCanBoID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
