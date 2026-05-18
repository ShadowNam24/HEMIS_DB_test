-- =============================================
-- Function: FN_Update_ToChucHopTacQuocTe
-- Mô tả: Cập nhật tổ chức hợp tác quốc tế theo mã
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_ToChucHopTacQuocTe(
    p_ID INT,
    p_MaHopTac VARCHAR(50) DEFAULT NULL,
    p_TenToChuc VARCHAR(500) DEFAULT NULL,
    p_MaQuocGia VARCHAR(10) DEFAULT NULL,
    p_NoiDung TEXT DEFAULT NULL,
    p_ThoiGianKyKet VARCHAR(10) DEFAULT NULL,
    p_KetQuaHopTac TEXT DEFAULT NULL,
    p_LoaiToChuc VARCHAR(200) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ThoiGianKyKetDate DATE := NULL;
BEGIN
    IF p_ID IS NULL THEN
        RETURN QUERY SELECT 'ERROR|ID|ID không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF NOT EXISTS (SELECT 1 FROM ToChucHopTacQuocTe WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'ERROR|ID|Không tìm thấy bản ghi'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK =====
    IF p_MaQuocGia IS NOT NULL AND TRIM(p_MaQuocGia) != '' THEN
        IF NOT EXISTS (SELECT 1 FROM DM_QuocTich WHERE Ma = p_MaQuocGia) THEN
            RETURN QUERY SELECT ('ERROR|MaQuocGia|Mã quốc gia ''' || p_MaQuocGia || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    -- ===== DATE CONVERSION =====
    IF p_ThoiGianKyKet IS NOT NULL AND TRIM(p_ThoiGianKyKet) != '' THEN
        BEGIN
            v_ThoiGianKyKetDate := TO_DATE(p_ThoiGianKyKet, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|ThoiGianKyKet|Định dạng ngày không hợp lệ: ''' || p_ThoiGianKyKet || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    UPDATE ToChucHopTacQuocTe SET
        MaHopTac = COALESCE(p_MaHopTac, MaHopTac),
        TenToChuc = COALESCE(p_TenToChuc, TenToChuc),
        MaQuocGia = COALESCE(p_MaQuocGia, MaQuocGia),
        NoiDung = COALESCE(p_NoiDung, NoiDung),
        ThoiGianKyKet = COALESCE(v_ThoiGianKyKetDate, ThoiGianKyKet),
        KetQuaHopTac = COALESCE(p_KetQuaHopTac, KetQuaHopTac),
        LoaiToChuc = COALESCE(p_LoaiToChuc, LoaiToChuc),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;
    
    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
