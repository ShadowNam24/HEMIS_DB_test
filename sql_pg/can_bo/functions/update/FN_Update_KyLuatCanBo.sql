-- =============================================
-- Function: FN_Update_KyLuatCanBo
-- Mô tả: Cập nhật thông tin kỷ luật cán bộ theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_KyLuatCanBo(
    p_KyLuatCanBoID INT,
    p_CanBoID INT DEFAULT NULL,
    p_MaLoaiKyLuat INT DEFAULT NULL,
    p_LyDo VARCHAR(1000) DEFAULT NULL,
    p_MaCapQuyetDinh INT DEFAULT NULL,
    p_NgayQuyetDinh VARCHAR(10) DEFAULT NULL,
    p_SoQuyetDinh VARCHAR(100) DEFAULT NULL,
    p_NamBiKyLuat INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayQuyetDinhDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM KyLuatCanBo WHERE ID = p_KyLuatCanBoID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_NgayQuyetDinh IS NOT NULL AND p_NgayQuyetDinh != '' THEN
        BEGIN
            v_NgayQuyetDinhDate := TO_DATE(p_NgayQuyetDinh, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayQuyetDinh|Định dạng không hợp lệ: ''' || p_NgayQuyetDinh || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    UPDATE KyLuatCanBo SET
        CanBoID = COALESCE(p_CanBoID, CanBoID),
        MaLoaiKyLuat = COALESCE(p_MaLoaiKyLuat, MaLoaiKyLuat),
        LyDo = COALESCE(p_LyDo, LyDo),
        MaCapQuyetDinh = COALESCE(p_MaCapQuyetDinh, MaCapQuyetDinh),
        NgayQuyetDinh = COALESCE(v_NgayQuyetDinhDate, NgayQuyetDinh),
        SoQuyetDinh = COALESCE(p_SoQuyetDinh, SoQuyetDinh),
        NamBiKyLuat = COALESCE(p_NamBiKyLuat, NamBiKyLuat),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_KyLuatCanBoID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_KyLuatCanBoID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
