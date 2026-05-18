-- =============================================
-- Function: FN_Update_DanhGiaXepLoai
-- Mô tả: Cập nhật thông tin đánh giá xếp loại theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_DanhGiaXepLoai(
    p_DanhGiaXepLoaiID INT,
    p_CanBoID INT DEFAULT NULL,
    p_MaDanhGia VARCHAR(10) DEFAULT NULL,
    p_NamDanhGia INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM DanhGiaXepLoai WHERE ID = p_DanhGiaXepLoaiID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    UPDATE DanhGiaXepLoai SET
        CanBoID = COALESCE(p_CanBoID, CanBoID),
        MaDanhGia = COALESCE(p_MaDanhGia, MaDanhGia),
        NamDanhGia = COALESCE(p_NamDanhGia, NamDanhGia),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_DanhGiaXepLoaiID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_DanhGiaXepLoaiID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
