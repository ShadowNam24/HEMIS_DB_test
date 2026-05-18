-- =============================================
-- Function: FN_Update_DeAnDuAnChuongTrinh
-- Mô tả: Cập nhật đề án/dự án/chương trình theo mã
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_DeAnDuAnChuongTrinh(
    p_ID INT,
    p_MaDeAn VARCHAR(50) DEFAULT NULL,
    p_TenDeAn VARCHAR(500) DEFAULT NULL,
    p_NoiDungTomTat TEXT DEFAULT NULL,
    p_MucTieu TEXT DEFAULT NULL,
    p_ThoiGianHopTacTu VARCHAR(10) DEFAULT NULL,
    p_ThoiGianHopTacDen VARCHAR(10) DEFAULT NULL,
    p_TongKinhPhi DECIMAL(18,2) DEFAULT NULL,
    p_MaNguonKinhPhi INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ThoiGianTuDate DATE := NULL;
    v_ThoiGianDenDate DATE := NULL;
BEGIN
    IF p_ID IS NULL THEN
        RETURN QUERY SELECT 'ERROR|ID|ID không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF NOT EXISTS (SELECT 1 FROM DeAnDuAnChuongTrinh WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'ERROR|ID|Không tìm thấy bản ghi'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK =====
    IF p_MaNguonKinhPhi IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_NguonKinhPhiDeAn WHERE Ma = p_MaNguonKinhPhi) THEN
        RETURN QUERY SELECT ('ERROR|MaNguonKinhPhi|Mã nguồn kinh phí ''' || p_MaNguonKinhPhi || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== DATE CONVERSION =====
    IF p_ThoiGianHopTacTu IS NOT NULL AND TRIM(p_ThoiGianHopTacTu) != '' THEN
        BEGIN
            v_ThoiGianTuDate := TO_DATE(p_ThoiGianHopTacTu, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT 'ERROR|ThoiGianHopTacTu|Định dạng ngày không hợp lệ'::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_ThoiGianHopTacDen IS NOT NULL AND TRIM(p_ThoiGianHopTacDen) != '' THEN
        BEGIN
            v_ThoiGianDenDate := TO_DATE(p_ThoiGianHopTacDen, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT 'ERROR|ThoiGianHopTacDen|Định dạng ngày không hợp lệ'::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    UPDATE DeAnDuAnChuongTrinh SET
        MaDeAn = COALESCE(p_MaDeAn, MaDeAn),
        TenDeAn = COALESCE(p_TenDeAn, TenDeAn),
        NoiDungTomTat = COALESCE(p_NoiDungTomTat, NoiDungTomTat),
        MucTieu = COALESCE(p_MucTieu, MucTieu),
        ThoiGianHopTacTu = COALESCE(v_ThoiGianTuDate, ThoiGianHopTacTu),
        ThoiGianHopTacDen = COALESCE(v_ThoiGianDenDate, ThoiGianHopTacDen),
        TongKinhPhi = COALESCE(p_TongKinhPhi, TongKinhPhi),
        MaNguonKinhPhi = COALESCE(p_MaNguonKinhPhi, MaNguonKinhPhi),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
