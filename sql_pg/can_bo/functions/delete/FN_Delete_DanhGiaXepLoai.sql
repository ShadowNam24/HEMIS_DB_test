-- =============================================
-- Function: FN_Delete_DanhGiaXepLoai
-- Mô tả: Xóa thông tin đánh giá xếp loại cán bộ theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_DanhGiaXepLoai(
    p_DanhGiaXepLoaiID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS(SELECT 1 FROM DanhGiaXepLoai WHERE ID = p_DanhGiaXepLoaiID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM DanhGiaXepLoai WHERE ID = p_DanhGiaXepLoaiID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_DanhGiaXepLoaiID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
