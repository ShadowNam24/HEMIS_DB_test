-- =============================================
-- Function: FN_Delete_HuongDanHocVien
-- Mô tả: Xóa thông tin hướng dẫn học viên theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_HuongDanHocVien(
    p_HuongDanHocVienID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS(SELECT 1 FROM HuongDanHocVien WHERE ID = p_HuongDanHocVienID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM HuongDanHocVien WHERE ID = p_HuongDanHocVienID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_HuongDanHocVienID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
