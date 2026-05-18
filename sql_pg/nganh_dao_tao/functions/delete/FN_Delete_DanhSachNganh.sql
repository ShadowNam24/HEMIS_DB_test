-- =============================================
-- Function: FN_Delete_DanhSachNganh
-- Mô tả: Xóa thông tin danh sách ngành đào tạo theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_DanhSachNganh(
    p_DanhSachNganhID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM DanhSachNganh WHERE ID = p_DanhSachNganhID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    DELETE FROM DanhSachNganh WHERE ID = p_DanhSachNganhID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_DanhSachNganhID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
