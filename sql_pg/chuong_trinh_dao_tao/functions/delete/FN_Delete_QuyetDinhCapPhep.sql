-- =============================================
-- Function: FN_Delete_QuyetDinhCapPhep
-- Mô tả: Xóa thông tin quyết định cấp phép theo ID
-- PostgreSQL Version
-- =============================================
CREATE OR REPLACE FUNCTION FN_Delete_QuyetDinhCapPhep(p_ID INT)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF p_ID IS NULL THEN RETURN QUERY SELECT 'ERROR|ID|required'::VARCHAR(1000), NULL::INT; RETURN; END IF;
    IF NOT EXISTS (SELECT 1 FROM QuyetDinhCapPhep WHERE QuyetDinhCapPhep.ID = p_ID) THEN RETURN QUERY SELECT ('ERROR|ID|not found '||p_ID)::VARCHAR(1000), NULL::INT; RETURN; END IF;
    DELETE FROM QuyetDinhCapPhep WHERE QuyetDinhCapPhep.ID = p_ID;
    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_ID;
EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|'||SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
