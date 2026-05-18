-- =============================================
-- Function: FN_Delete_CoCauToChuc
-- Mô tả: Xóa thông tin cơ cấu tổ chức theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_CoCauToChuc(
    p_ID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_MaPhongBan VARCHAR(50);
BEGIN
    SELECT MaPhongBan INTO v_MaPhongBan FROM CoCauToChuc WHERE ID = p_ID;
    
    IF v_MaPhongBan IS NULL THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    WITH RECURSIVE subordinates AS (
        SELECT ID, MaPhongBan
        FROM CoCauToChuc
        WHERE ID = p_ID
        UNION ALL
        SELECT c.ID, c.MaPhongBan
        FROM CoCauToChuc c
        INNER JOIN subordinates s ON s.MaPhongBan = c.MaPhongBanCha
    )
    DELETE FROM CoCauToChuc WHERE ID IN (SELECT ID FROM subordinates WHERE ID != p_ID);

    DELETE FROM CoCauToChuc WHERE ID = p_ID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_ID;

EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
