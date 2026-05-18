-- =============================================
-- Function: FN_Update_QuaTrinhCongTac
-- Mô tả: Cập nhật thông tin quá trình công tác theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_QuaTrinhCongTac(
    p_QuaTrinhCongTacID INT,
    p_CanBoID INT DEFAULT NULL,
    p_TuThangNam VARCHAR(10) DEFAULT NULL,
    p_DenThangNam VARCHAR(10) DEFAULT NULL,
    p_MaChucVu VARCHAR(10) DEFAULT NULL,
    p_MaChucDanhGiangVien INT DEFAULT NULL,
    p_DonViCongTac VARCHAR(500) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_TuThangNamDate DATE := NULL;
    v_DenThangNamDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM QuaTrinhCongTac WHERE ID = p_QuaTrinhCongTacID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_TuThangNam IS NOT NULL AND p_TuThangNam != '' THEN
        BEGIN
            v_TuThangNamDate := TO_DATE(p_TuThangNam, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|TuThangNam|Định dạng không hợp lệ: ''' || p_TuThangNam || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_DenThangNam IS NOT NULL AND p_DenThangNam != '' THEN
        BEGIN
            v_DenThangNamDate := TO_DATE(p_DenThangNam, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|DenThangNam|Định dạng không hợp lệ: ''' || p_DenThangNam || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    UPDATE QuaTrinhCongTac SET
        CanBoID = COALESCE(p_CanBoID, CanBoID),
        TuThangNam = COALESCE(v_TuThangNamDate, TuThangNam),
        DenThangNam = COALESCE(v_DenThangNamDate, DenThangNam),
        MaChucVu = COALESCE(p_MaChucVu, MaChucVu),
        MaChucDanhGiangVien = COALESCE(p_MaChucDanhGiangVien, MaChucDanhGiangVien),
        DonViCongTac = COALESCE(p_DonViCongTac, DonViCongTac),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_QuaTrinhCongTacID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_QuaTrinhCongTacID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
