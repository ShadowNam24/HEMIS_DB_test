-- =============================================
-- Function: FN_Delete_GiangVienDuocCuDiDaoTao
-- Mô tả: Xóa giảng viên được cử đi đào tạo theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_GiangVienDuocCuDiDaoTao(
    p_ID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM GiangVienDuocCuDiDaoTao WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM GiangVienDuocCuDiDaoTao WHERE ID = p_ID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
