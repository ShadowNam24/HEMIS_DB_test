-- =============================================
-- Function: FN_Update_DoiTuongChinhSachCanBo
-- Mô tả: Cập nhật thông tin đối tượng chính sách theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_DoiTuongChinhSachCanBo(
    p_DoiTuongChinhSachCanBoID INT,
    p_CanBoID INT DEFAULT NULL,
    p_MaDoiTuongChinhSach INT DEFAULT NULL,
    p_TuNgay VARCHAR(10) DEFAULT NULL,
    p_DenNgay VARCHAR(10) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_TuNgayDate DATE := NULL;
    v_DenNgayDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM DoiTuongChinhSachCanBo WHERE ID = p_DoiTuongChinhSachCanBoID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_TuNgay IS NOT NULL AND p_TuNgay != '' THEN
        BEGIN
            v_TuNgayDate := TO_DATE(p_TuNgay, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|TuNgay|Định dạng không hợp lệ: ''' || p_TuNgay || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_DenNgay IS NOT NULL AND p_DenNgay != '' THEN
        BEGIN
            v_DenNgayDate := TO_DATE(p_DenNgay, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|DenNgay|Định dạng không hợp lệ: ''' || p_DenNgay || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    UPDATE DoiTuongChinhSachCanBo SET
        CanBoID = COALESCE(p_CanBoID, CanBoID),
        MaDoiTuongChinhSach = COALESCE(p_MaDoiTuongChinhSach, MaDoiTuongChinhSach),
        TuNgay = COALESCE(v_TuNgayDate, TuNgay),
        DenNgay = COALESCE(v_DenNgayDate, DenNgay),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_DoiTuongChinhSachCanBoID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_DoiTuongChinhSachCanBoID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
