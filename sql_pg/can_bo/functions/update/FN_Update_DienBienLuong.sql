-- =============================================
-- Function: FN_Update_DienBienLuong
-- Mô tả: Cập nhật thông tin diễn biến lương theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_DienBienLuong(
    p_DienBienLuongID INT,
    p_CanBoID INT DEFAULT NULL,
    p_MaTrinhDoDaoTao INT DEFAULT NULL,
    p_NgayThangNam VARCHAR(10) DEFAULT NULL,
    p_MaBacLuong INT DEFAULT NULL,
    p_MaHeSoLuong INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayThangNamDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM DienBienLuong WHERE ID = p_DienBienLuongID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_NgayThangNam IS NOT NULL AND p_NgayThangNam != '' THEN
        BEGIN
            v_NgayThangNamDate := TO_DATE(p_NgayThangNam, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayThangNam|Định dạng không hợp lệ: ''' || p_NgayThangNam || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    UPDATE DienBienLuong SET
        CanBoID = COALESCE(p_CanBoID, CanBoID),
        MaTrinhDoDaoTao = COALESCE(p_MaTrinhDoDaoTao, MaTrinhDoDaoTao),
        NgayThangNam = COALESCE(v_NgayThangNamDate, NgayThangNam),
        MaBacLuong = COALESCE(p_MaBacLuong, MaBacLuong),
        MaHeSoLuong = COALESCE(p_MaHeSoLuong, MaHeSoLuong),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_DienBienLuongID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_DienBienLuongID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
