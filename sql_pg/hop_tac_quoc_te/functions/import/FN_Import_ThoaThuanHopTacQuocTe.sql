-- =============================================
-- Function: FN_Import_ThoaThuanHopTacQuocTe
-- Mô tả: Import thông tin thỏa thuận hợp tác quốc tế
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_ThoaThuanHopTacQuocTe(
    p_MaThoaThuan VARCHAR(50),
    p_TenThoaThuan VARCHAR(500),
    p_NgayKyKet VARCHAR(10),
    p_NoiDungTomTat TEXT DEFAULT NULL,
    p_TenToChucCaNhanHopTac VARCHAR(500) DEFAULT NULL,
    p_SoVanBanKyKet VARCHAR(100) DEFAULT NULL,
    p_MaQuocGiaHopTac VARCHAR(10) DEFAULT NULL,
    p_NgayHetHan VARCHAR(10) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayKyKetDate DATE;
    v_NgayHetHanDate DATE := NULL;
    v_ID INT;
    v_Result VARCHAR(50);
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaThoaThuan IS NULL OR TRIM(p_MaThoaThuan) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaThoaThuan|Mã thỏa thuận không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_TenThoaThuan IS NULL OR TRIM(p_TenThoaThuan) = '' THEN
        RETURN QUERY SELECT 'ERROR|TenThoaThuan|Tên thỏa thuận không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_NgayKyKet IS NULL OR TRIM(p_NgayKyKet) = '' THEN
        RETURN QUERY SELECT 'ERROR|NgayKyKet|Ngày ký kết không được để trống'::VARCHAR(1000), NULL::INT;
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
    BEGIN
        v_NgayKyKetDate := TO_DATE(p_NgayKyKet, 'DD/MM/YYYY');
    EXCEPTION WHEN OTHERS THEN
        RETURN QUERY SELECT 'ERROR|NgayKyKet|Định dạng ngày không hợp lệ'::VARCHAR(1000), NULL::INT;
        RETURN;
    END;
    
    IF p_NgayHetHan IS NOT NULL AND TRIM(p_NgayHetHan) != '' THEN
        BEGIN
            v_NgayHetHanDate := TO_DATE(p_NgayHetHan, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT 'ERROR|NgayHetHan|Định dạng ngày không hợp lệ'::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM ThoaThuanHopTacQuocTe WHERE MaThoaThuan = p_MaThoaThuan) THEN
        UPDATE ThoaThuanHopTacQuocTe SET
            TenThoaThuan = p_TenThoaThuan,
            NoiDungTomTat = COALESCE(p_NoiDungTomTat, NoiDungTomTat),
            TenToChucCaNhanHopTac = COALESCE(p_TenToChucCaNhanHopTac, TenToChucCaNhanHopTac),
            NgayKyKet = v_NgayKyKetDate,
            SoVanBanKyKet = COALESCE(p_SoVanBanKyKet, SoVanBanKyKet),
            MaQuocGiaHopTac = COALESCE(p_MaQuocGiaHopTac, MaQuocGiaHopTac),
            NgayHetHan = COALESCE(v_NgayHetHanDate, NgayHetHan),
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaThoaThuan = p_MaThoaThuan;
        
        SELECT ID INTO v_ID FROM ThoaThuanHopTacQuocTe WHERE MaThoaThuan = p_MaThoaThuan;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO ThoaThuanHopTacQuocTe (
            MaThoaThuan, TenThoaThuan, NoiDungTomTat, TenToChucCaNhanHopTac,
            NgayKyKet, SoVanBanKyKet, MaQuocGiaHopTac, NgayHetHan
        )
        VALUES (
            p_MaThoaThuan, p_TenThoaThuan, p_NoiDungTomTat, p_TenToChucCaNhanHopTac,
            v_NgayKyKetDate, p_SoVanBanKyKet, p_MaQuocGiaHopTac, v_NgayHetHanDate
        )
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
