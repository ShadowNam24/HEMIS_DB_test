-- =============================================
-- Function: FN_Delete_HocTapSinhVien
-- Mô tả: Xóa thông tin học tập sinh viên theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_HocTapSinhVien(
    p_HocTapSinhVienID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM HocTapSinhVien WHERE ID = p_HocTapSinhVienID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM HocTapSinhVien WHERE ID = p_HocTapSinhVienID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_HocTapSinhVienID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
