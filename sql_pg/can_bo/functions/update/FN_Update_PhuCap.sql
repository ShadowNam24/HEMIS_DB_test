-- =============================================
-- Function: FN_Update_PhuCap
-- Mô tả: Cập nhật thông tin phụ cấp theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_PhuCap(
    p_PhuCapID INT,
    p_CanBoID INT DEFAULT NULL,
    p_PhuCapThuHutNghe DECIMAL(5,2) DEFAULT NULL,
    p_PhuCapThamNien DECIMAL(5,2) DEFAULT NULL,
    p_PhuCapUuDaiNghe DECIMAL(5,2) DEFAULT NULL,
    p_PhuCapChucVu DECIMAL(5,2) DEFAULT NULL,
    p_PhuCapDocHai DECIMAL(5,2) DEFAULT NULL,
    p_PhuCapKhac DECIMAL(5,2) DEFAULT NULL,
    p_MaBacLuong INT DEFAULT NULL,
    p_PhanTramVuotKhung DECIMAL(5,2) DEFAULT NULL,
    p_MaHeSoLuong INT DEFAULT NULL,
    p_NgayHuongLuong VARCHAR(10) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayHuongLuongDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM PhuCap WHERE ID = p_PhuCapID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_NgayHuongLuong IS NOT NULL AND p_NgayHuongLuong != '' THEN
        BEGIN
            v_NgayHuongLuongDate := TO_DATE(p_NgayHuongLuong, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayHuongLuong|Định dạng không hợp lệ: ''' || p_NgayHuongLuong || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    UPDATE PhuCap SET
        CanBoID = COALESCE(p_CanBoID, CanBoID),
        PhuCapThuHutNghe = COALESCE(p_PhuCapThuHutNghe, PhuCapThuHutNghe),
        PhuCapThamNien = COALESCE(p_PhuCapThamNien, PhuCapThamNien),
        PhuCapUuDaiNghe = COALESCE(p_PhuCapUuDaiNghe, PhuCapUuDaiNghe),
        PhuCapChucVu = COALESCE(p_PhuCapChucVu, PhuCapChucVu),
        PhuCapDocHai = COALESCE(p_PhuCapDocHai, PhuCapDocHai),
        PhuCapKhac = COALESCE(p_PhuCapKhac, PhuCapKhac),
        MaBacLuong = COALESCE(p_MaBacLuong, MaBacLuong),
        PhanTramVuotKhung = COALESCE(p_PhanTramVuotKhung, PhanTramVuotKhung),
        MaHeSoLuong = COALESCE(p_MaHeSoLuong, MaHeSoLuong),
        NgayHuongLuong = COALESCE(v_NgayHuongLuongDate, NgayHuongLuong),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_PhuCapID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_PhuCapID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
