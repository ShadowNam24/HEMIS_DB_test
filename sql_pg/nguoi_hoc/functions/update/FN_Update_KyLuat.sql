-- =============================================
-- Function: FN_Update_KyLuat
-- Mô tả: Cập nhật thông tin kỷ luật theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_KyLuat(
    p_KyLuatID INT,
    p_NguoiHocID INT DEFAULT NULL,
    p_MaLoaiKyLuat INT DEFAULT NULL,
    p_LyDo VARCHAR(1000) DEFAULT NULL,
    p_MaCapQuyetDinh INT DEFAULT NULL,
    p_SoQuyetDinh VARCHAR(100) DEFAULT NULL,
    p_NgayQuyetDinh VARCHAR(10) DEFAULT NULL,
    p_NamBiKyLuat INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayQuyetDinhDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM KyLuat WHERE ID = p_KyLuatID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_NgayQuyetDinh IS NOT NULL AND p_NgayQuyetDinh != '' THEN
        v_NgayQuyetDinhDate := TO_DATE(p_NgayQuyetDinh, 'DD/MM/YYYY');
    END IF;

    UPDATE KyLuat SET
        NguoiHocID = COALESCE(p_NguoiHocID, NguoiHocID),
        MaLoaiKyLuat = COALESCE(p_MaLoaiKyLuat, MaLoaiKyLuat),
        LyDo = COALESCE(p_LyDo, LyDo),
        MaCapQuyetDinh = COALESCE(p_MaCapQuyetDinh, MaCapQuyetDinh),
        SoQuyetDinh = COALESCE(p_SoQuyetDinh, SoQuyetDinh),
        NgayQuyetDinh = COALESCE(v_NgayQuyetDinhDate, NgayQuyetDinh),
        NamBiKyLuat = COALESCE(p_NamBiKyLuat, NamBiKyLuat),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_KyLuatID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_KyLuatID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
