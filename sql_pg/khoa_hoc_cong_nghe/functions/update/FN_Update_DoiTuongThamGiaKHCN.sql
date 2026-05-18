-- =============================================
-- Function: FN_Update_DoiTuongThamGiaKHCN
-- Mô tả: Cập nhật đối tượng tham gia KHCN theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_DoiTuongThamGiaKHCN(
    p_ID INT,
    p_MaLoaiThamGia VARCHAR(50) DEFAULT NULL,
    p_MaLoaiThamGiaChiTiet VARCHAR(50) DEFAULT NULL,
    p_MaDoiTuongThamGia VARCHAR(50) DEFAULT NULL,
    p_MaVaiTro VARCHAR(50) DEFAULT NULL,
    p_MaPhanLoai VARCHAR(50) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS(SELECT 1 FROM DoiTuongThamGiaKHCN WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT; RETURN;
    END IF;

    UPDATE DoiTuongThamGiaKHCN SET
        MaLoaiThamGia = COALESCE(p_MaLoaiThamGia, MaLoaiThamGia),
        MaLoaiThamGiaChiTiet = COALESCE(p_MaLoaiThamGiaChiTiet, MaLoaiThamGiaChiTiet),
        MaDoiTuongThamGia = COALESCE(p_MaDoiTuongThamGia, MaDoiTuongThamGia),
        MaVaiTro = COALESCE(p_MaVaiTro, MaVaiTro),
        MaPhanLoai = COALESCE(p_MaPhanLoai, MaPhanLoai),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
