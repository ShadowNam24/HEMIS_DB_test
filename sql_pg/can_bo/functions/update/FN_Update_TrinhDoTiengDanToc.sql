-- =============================================
-- Function: FN_Update_TrinhDoTiengDanToc
-- Mô tả: Cập nhật thông tin trình độ tiếng dân tộc theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_TrinhDoTiengDanToc(
    p_TrinhDoTiengDanTocID INT,
    p_CanBoID INT DEFAULT NULL,
    p_MaTiengDanToc INT DEFAULT NULL,
    p_MaKhungTrinhDo INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM TrinhDoTiengDanToc WHERE ID = p_TrinhDoTiengDanTocID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    UPDATE TrinhDoTiengDanToc SET
        CanBoID = COALESCE(p_CanBoID, CanBoID),
        MaTiengDanToc = COALESCE(p_MaTiengDanToc, MaTiengDanToc),
        MaKhungTrinhDo = COALESCE(p_MaKhungTrinhDo, MaKhungTrinhDo),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_TrinhDoTiengDanTocID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_TrinhDoTiengDanTocID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
