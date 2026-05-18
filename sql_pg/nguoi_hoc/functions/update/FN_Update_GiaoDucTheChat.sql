-- =============================================
-- Function: FN_Update_GiaoDucTheChat
-- Mô tả: Cập nhật thông tin giáo dục thể chất theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_GiaoDucTheChat(
    p_GiaoDucTheChatID INT,
    p_NguoiHocID INT DEFAULT NULL,
    p_KetQuaHocTap VARCHAR(500) DEFAULT NULL,
    p_TieuChuanDanhGiaXepLoai VARCHAR(500) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM GiaoDucTheChat WHERE ID = p_GiaoDucTheChatID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    UPDATE GiaoDucTheChat SET
        NguoiHocID = COALESCE(p_NguoiHocID, NguoiHocID),
        KetQuaHocTap = COALESCE(p_KetQuaHocTap, KetQuaHocTap),
        TieuChuanDanhGiaXepLoai = COALESCE(p_TieuChuanDanhGiaXepLoai, TieuChuanDanhGiaXepLoai),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_GiaoDucTheChatID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_GiaoDucTheChatID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
