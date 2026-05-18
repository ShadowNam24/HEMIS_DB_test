-- =============================================
-- Function: FN_Update_ThoaThuanHopTacQuocTe
-- Mô tả: Cập nhật thỏa thuận hợp tác quốc tế theo mã
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_ThoaThuanHopTacQuocTe(
    p_ID INT,
    p_MaThoaThuan VARCHAR(50) DEFAULT NULL,
    p_TenThoaThuan VARCHAR(500) DEFAULT NULL,
    p_NoiDungTomTat TEXT DEFAULT NULL,
    p_TenToChucCaNhanHopTac VARCHAR(500) DEFAULT NULL,
    p_NgayKyKet VARCHAR(10) DEFAULT NULL,
    p_SoVanBanKyKet VARCHAR(100) DEFAULT NULL,
    p_MaQuocGiaHopTac VARCHAR(10) DEFAULT NULL,
    p_NgayHetHan VARCHAR(10) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayKyKetDate DATE := NULL;
    v_NgayHetHanDate DATE := NULL;
BEGIN
    IF p_ID IS NULL THEN
        RETURN QUERY SELECT 'ERROR|ID|ID không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF NOT EXISTS (SELECT 1 FROM ThoaThuanHopTacQuocTe WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'ERROR|ID|Không tìm thấy bản ghi'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK =====
    IF p_MaQuocGiaHopTac IS NOT NULL AND TRIM(p_MaQuocGiaHopTac) != '' THEN
        IF NOT EXISTS (SELECT 1 FROM DM_QuocTich WHERE Ma = p_MaQuocGiaHopTac) THEN
            RETURN QUERY SELECT ('ERROR|MaQuocGiaHopTac|Mã quốc gia ''' || p_MaQuocGiaHopTac || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    -- ===== DATE CONVERSION =====
    IF p_NgayKyKet IS NOT NULL AND TRIM(p_NgayKyKet) != '' THEN
        BEGIN
            v_NgayKyKetDate := TO_DATE(p_NgayKyKet, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT 'ERROR|NgayKyKet|Định dạng ngày không hợp lệ'::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_NgayHetHan IS NOT NULL AND TRIM(p_NgayHetHan) != '' THEN
        BEGIN
            v_NgayHetHanDate := TO_DATE(p_NgayHetHan, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT 'ERROR|NgayHetHan|Định dạng ngày không hợp lệ'::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    UPDATE ThoaThuanHopTacQuocTe SET
        MaThoaThuan = COALESCE(p_MaThoaThuan, MaThoaThuan),
        TenThoaThuan = COALESCE(p_TenThoaThuan, TenThoaThuan),
        NoiDungTomTat = COALESCE(p_NoiDungTomTat, NoiDungTomTat),
        TenToChucCaNhanHopTac = COALESCE(p_TenToChucCaNhanHopTac, TenToChucCaNhanHopTac),
        NgayKyKet = COALESCE(v_NgayKyKetDate, NgayKyKet),
        SoVanBanKyKet = COALESCE(p_SoVanBanKyKet, SoVanBanKyKet),
        MaQuocGiaHopTac = COALESCE(p_MaQuocGiaHopTac, MaQuocGiaHopTac),
        NgayHetHan = COALESCE(v_NgayHetHanDate, NgayHetHan),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
