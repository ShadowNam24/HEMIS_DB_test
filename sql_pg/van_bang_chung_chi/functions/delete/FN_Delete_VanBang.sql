-- =============================================
-- Function: FN_Delete_VanBang
-- Mô tả: Xóa thông tin văn bằng chứng chỉ theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_VanBang(p_ID INT)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF p_ID IS NULL THEN RETURN QUERY SELECT 'ERROR|ID|required'::VARCHAR(1000), NULL::INT; RETURN; END IF;
    IF NOT EXISTS (SELECT 1 FROM VanBang WHERE ID = p_ID) THEN 
        RETURN QUERY SELECT 'ERROR|ID|not found'::VARCHAR(1000), NULL::INT; RETURN; 
    END IF;
    
    DELETE FROM VanBang WHERE ID = p_ID;
    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_ID;
EXCEPTION WHEN OTHERS THEN 
    RETURN QUERY SELECT ('ERROR|System: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
