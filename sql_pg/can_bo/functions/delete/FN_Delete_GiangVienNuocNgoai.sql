-- =============================================
-- Function: FN_Delete_GiangVienNuocNgoai
-- Mô tả: Xóa thông tin giảng viên nước ngoài theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_GiangVienNuocNgoai(
    p_GiangVienNuocNgoaiID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM GiangVienNuocNgoai WHERE ID = p_GiangVienNuocNgoaiID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM GiangVienNuocNgoai WHERE ID = p_GiangVienNuocNgoaiID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_GiangVienNuocNgoaiID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
