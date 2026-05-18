-- =============================================
-- Function: FN_Update_ThongTinNhomNganhDaoTao
-- Mô tả: Cập nhật thông tin nhóm ngành đào tạo theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_ThongTinNhomNganhDaoTao(
    p_ID INT,
    p_MaLinhVucDaoTao INT DEFAULT NULL,
    p_MaNhomNganh VARCHAR(10) DEFAULT NULL,
    p_MaNganhDaoTao VARCHAR(20) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM ThongTinNhomNganhDaoTao WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    UPDATE ThongTinNhomNganhDaoTao SET
        MaLinhVucDaoTao = COALESCE(p_MaLinhVucDaoTao, MaLinhVucDaoTao),
        MaNhomNganh = COALESCE(p_MaNhomNganh, MaNhomNganh),
        MaNganhDaoTao = COALESCE(p_MaNganhDaoTao, MaNganhDaoTao),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
