-- =============================================
-- Function: FN_Update_ThongTinLinhVucDaoTao
-- Mô tả: Cập nhật thông tin lĩnh vực đào tạo theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_ThongTinLinhVucDaoTao(
    p_ID INT,
    p_MaKhoiNganh VARCHAR(10) DEFAULT NULL,
    p_MaLinhVucDaoTao INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM ThongTinLinhVucDaoTao WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    UPDATE ThongTinLinhVucDaoTao SET
        MaKhoiNganh = COALESCE(p_MaKhoiNganh, MaKhoiNganh),
        MaLinhVucDaoTao = COALESCE(p_MaLinhVucDaoTao, MaLinhVucDaoTao),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
