-- =============================================
-- Function: FN_Update_ChiTieuTuyenSinh
-- Mô tả: Cập nhật chỉ tiêu tuyển sinh theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_ChiTieuTuyenSinh(
    p_ID INT,
    p_MaLoaiHinhDaoTao INT DEFAULT NULL,
    p_MaNganhDaoTao VARCHAR(20) DEFAULT NULL,
    p_Nam INT DEFAULT NULL,
    p_ChiTieu INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM ChiTieuTuyenSinh WHERE ChiTieuTuyenSinh.ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(20), NULL::INT;
        RETURN;
    END IF;

    UPDATE ChiTieuTuyenSinh SET
        MaLoaiHinhDaoTao = COALESCE(p_MaLoaiHinhDaoTao, ChiTieuTuyenSinh.MaLoaiHinhDaoTao),
        MaNganhDaoTao = COALESCE(p_MaNganhDaoTao, ChiTieuTuyenSinh.MaNganhDaoTao),
        Nam = COALESCE(p_Nam, ChiTieuTuyenSinh.Nam),
        ChiTieu = COALESCE(p_ChiTieu, ChiTieuTuyenSinh.ChiTieu),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ChiTieuTuyenSinh.ID = p_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(20), p_ID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
