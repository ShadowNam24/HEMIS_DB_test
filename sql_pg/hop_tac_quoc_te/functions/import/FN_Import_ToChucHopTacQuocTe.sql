-- =============================================
-- Function: FN_Import_ToChucHopTacQuocTe
-- Mô tả: Import thông tin tổ chức hợp tác quốc tế
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_ToChucHopTacQuocTe(
    p_MaHopTac VARCHAR(50),
    p_TenToChuc VARCHAR(500),
    p_MaQuocGia VARCHAR(10),
    p_ThoiGianKyKet VARCHAR(10),
    p_NoiDung TEXT DEFAULT NULL,
    p_KetQuaHopTac TEXT DEFAULT NULL,
    p_LoaiToChuc VARCHAR(200) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ThoiGianKyKetDate DATE;
    v_ID INT;
    v_Result VARCHAR(50);
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaHopTac IS NULL OR TRIM(p_MaHopTac) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaHopTac|Mã hợp tác không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_TenToChuc IS NULL OR TRIM(p_TenToChuc) = '' THEN
        RETURN QUERY SELECT 'ERROR|TenToChuc|Tên tổ chức không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaQuocGia IS NULL OR TRIM(p_MaQuocGia) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaQuocGia|Mã quốc gia không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_ThoiGianKyKet IS NULL OR TRIM(p_ThoiGianKyKet) = '' THEN
        RETURN QUERY SELECT 'ERROR|ThoiGianKyKet|Thời gian ký kết không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK =====
    IF NOT EXISTS (SELECT 1 FROM public.DM_QuocTich WHERE Ma = p_MaQuocGia) THEN
        RETURN QUERY SELECT ('ERROR|MaQuocGia|Mã quốc gia ''' || p_MaQuocGia || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== DATE CONVERSION =====
    BEGIN
        v_ThoiGianKyKetDate := TO_DATE(p_ThoiGianKyKet, 'DD/MM/YYYY');
    EXCEPTION WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|ThoiGianKyKet|Định dạng ngày không hợp lệ: ''' || p_ThoiGianKyKet || '''')::VARCHAR(1000), NULL::INT;
        RETURN;
    END;
    
    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM ToChucHopTacQuocTe WHERE MaHopTac = p_MaHopTac) THEN
        UPDATE ToChucHopTacQuocTe SET
            TenToChuc = p_TenToChuc,
            MaQuocGia = p_MaQuocGia,
            NoiDung = COALESCE(p_NoiDung, NoiDung),
            ThoiGianKyKet = v_ThoiGianKyKetDate,
            KetQuaHopTac = COALESCE(p_KetQuaHopTac, KetQuaHopTac),
            LoaiToChuc = COALESCE(p_LoaiToChuc, LoaiToChuc),
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaHopTac = p_MaHopTac;
        
        SELECT ID INTO v_ID FROM ToChucHopTacQuocTe WHERE MaHopTac = p_MaHopTac;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO ToChucHopTacQuocTe (MaHopTac, TenToChuc, MaQuocGia, NoiDung, ThoiGianKyKet, KetQuaHopTac, LoaiToChuc)
        VALUES (p_MaHopTac, p_TenToChuc, p_MaQuocGia, p_NoiDung, v_ThoiGianKyKetDate, p_KetQuaHopTac, p_LoaiToChuc)
        RETURNING ID INTO v_ID;
        v_Result := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_Result::VARCHAR(1000), v_ID;
EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
