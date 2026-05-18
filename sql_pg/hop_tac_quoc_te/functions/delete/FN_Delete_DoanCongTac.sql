-- =============================================
-- Function: FN_Delete_DoanCongTac
-- Mô tả: Xóa đoàn công tác và thành phần liên quan theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_DoanCongTac(
    p_ID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_MaDoanCongTac VARCHAR(50);
BEGIN
    IF NOT EXISTS (SELECT 1 FROM DoanCongTac WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- Lấy mã đoàn công tác để xóa thành phần liên quan
    SELECT MaDoanCongTac INTO v_MaDoanCongTac FROM DoanCongTac WHERE ID = p_ID;
    
    DELETE FROM ThanhPhanDoanCongTac WHERE MaDoanCongTac = v_MaDoanCongTac;
    DELETE FROM DoanCongTac WHERE ID = p_ID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
