-- =============================================
-- Function: FN_Import_DeAnDuAnChuongTrinh
-- Mô tả: Import thông tin đề án/dự án/chương trình
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_DeAnDuAnChuongTrinh(
    p_MaDeAn VARCHAR(50),
    p_TenDeAn VARCHAR(500),
    p_ThoiGianHopTacTu VARCHAR(10),
    p_NoiDungTomTat TEXT DEFAULT NULL,
    p_MucTieu TEXT DEFAULT NULL,
    p_ThoiGianHopTacDen VARCHAR(10) DEFAULT NULL,
    p_TongKinhPhi DECIMAL(18,2) DEFAULT NULL,
    p_MaNguonKinhPhi INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ThoiGianTuDate DATE;
    v_ThoiGianDenDate DATE := NULL;
    v_ID INT;
    v_Result VARCHAR(50);
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaDeAn IS NULL OR TRIM(p_MaDeAn) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaDeAn|Mã đề án không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_TenDeAn IS NULL OR TRIM(p_TenDeAn) = '' THEN
        RETURN QUERY SELECT 'ERROR|TenDeAn|Tên đề án không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_ThoiGianHopTacTu IS NULL OR TRIM(p_ThoiGianHopTacTu) = '' THEN
        RETURN QUERY SELECT 'ERROR|ThoiGianHopTacTu|Thời gian hợp tác từ không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK =====
    IF p_MaNguonKinhPhi IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_NguonKinhPhiDeAn WHERE Ma = p_MaNguonKinhPhi) THEN
        RETURN QUERY SELECT ('ERROR|MaNguonKinhPhi|Mã nguồn kinh phí ''' || p_MaNguonKinhPhi || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== DATE CONVERSION =====
    BEGIN
        v_ThoiGianTuDate := TO_DATE(p_ThoiGianHopTacTu, 'DD/MM/YYYY');
    EXCEPTION WHEN OTHERS THEN
        RETURN QUERY SELECT 'ERROR|ThoiGianHopTacTu|Định dạng ngày không hợp lệ'::VARCHAR(1000), NULL::INT;
        RETURN;
    END;
    
    IF p_ThoiGianHopTacDen IS NOT NULL AND TRIM(p_ThoiGianHopTacDen) != '' THEN
        BEGIN
            v_ThoiGianDenDate := TO_DATE(p_ThoiGianHopTacDen, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT 'ERROR|ThoiGianHopTacDen|Định dạng ngày không hợp lệ'::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM DeAnDuAnChuongTrinh WHERE MaDeAn = p_MaDeAn) THEN
        UPDATE DeAnDuAnChuongTrinh SET
            TenDeAn = p_TenDeAn,
            NoiDungTomTat = COALESCE(p_NoiDungTomTat, NoiDungTomTat),
            MucTieu = COALESCE(p_MucTieu, MucTieu),
            ThoiGianHopTacTu = v_ThoiGianTuDate,
            ThoiGianHopTacDen = COALESCE(v_ThoiGianDenDate, ThoiGianHopTacDen),
            TongKinhPhi = COALESCE(p_TongKinhPhi, TongKinhPhi),
            MaNguonKinhPhi = COALESCE(p_MaNguonKinhPhi, MaNguonKinhPhi),
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaDeAn = p_MaDeAn;
        
        SELECT ID INTO v_ID FROM DeAnDuAnChuongTrinh WHERE MaDeAn = p_MaDeAn;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO DeAnDuAnChuongTrinh (
            MaDeAn, TenDeAn, NoiDungTomTat, MucTieu,
            ThoiGianHopTacTu, ThoiGianHopTacDen, TongKinhPhi, MaNguonKinhPhi
        )
        VALUES (
            p_MaDeAn, p_TenDeAn, p_NoiDungTomTat, p_MucTieu,
            v_ThoiGianTuDate, v_ThoiGianDenDate, p_TongKinhPhi, p_MaNguonKinhPhi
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
