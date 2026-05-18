-- =============================================
-- Function: FN_Update_ToChucHopTacDoanhNghiep
-- Mô tả: Cập nhật thông tin tổ chức hợp tác doanh nghiệp theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_ToChucHopTacDoanhNghiep(
    p_ToChucHopTacID INT,
    p_MaHopTacDoanhNghiep VARCHAR(50) DEFAULT NULL,
    p_TenHopTacDoanhNghiep VARCHAR(500) DEFAULT NULL,
    p_NoiDungHopTac TEXT DEFAULT NULL,
    p_NgayKyKet VARCHAR(10) DEFAULT NULL,
    p_KetQuaHopTac TEXT DEFAULT NULL,
    p_MaLoaiDeAn INT DEFAULT NULL,
    p_GiaTriGiaoDichKHCN DECIMAL(18,2) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayKyKetDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM ToChucHopTacDoanhNghiep WHERE ID = p_ToChucHopTacID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_NgayKyKet IS NOT NULL AND p_NgayKyKet != '' THEN
        BEGIN
            v_NgayKyKetDate := TO_DATE(p_NgayKyKet, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayKyKet|Định dạng ngày ký kết không hợp lệ: ''' || p_NgayKyKet || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    UPDATE ToChucHopTacDoanhNghiep SET
        MaHopTacDoanhNghiep = COALESCE(p_MaHopTacDoanhNghiep, MaHopTacDoanhNghiep),
        TenHopTacDoanhNghiep = COALESCE(p_TenHopTacDoanhNghiep, TenHopTacDoanhNghiep),
        NoiDungHopTac = COALESCE(p_NoiDungHopTac, NoiDungHopTac),
        NgayKyKet = COALESCE(v_NgayKyKetDate, NgayKyKet),
        KetQuaHopTac = COALESCE(p_KetQuaHopTac, KetQuaHopTac),
        MaLoaiDeAn = COALESCE(p_MaLoaiDeAn, MaLoaiDeAn),
        GiaTriGiaoDichKHCN = COALESCE(p_GiaTriGiaoDichKHCN, GiaTriGiaoDichKHCN),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ToChucHopTacID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ToChucHopTacID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
