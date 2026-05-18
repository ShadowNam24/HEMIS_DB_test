-- =============================================
-- Function: FN_Delete_ToChucHopTacQuocTe
-- Mô tả: Xóa tổ chức hợp tác quốc tế và dữ liệu liên quan theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_ToChucHopTacQuocTe(
    p_ID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_MaHopTac VARCHAR(50);
BEGIN
    IF NOT EXISTS (SELECT 1 FROM ToChucHopTacQuocTe WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- Lấy mã hợp tác để xóa dữ liệu liên quan
    SELECT MaHopTac INTO v_MaHopTac FROM ToChucHopTacQuocTe WHERE ID = p_ID;
    
    DELETE FROM ThongTinHopTacVoiToChuc WHERE MaHopTac = v_MaHopTac;
    DELETE FROM ToChucHopTacQuocTe WHERE ID = p_ID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
