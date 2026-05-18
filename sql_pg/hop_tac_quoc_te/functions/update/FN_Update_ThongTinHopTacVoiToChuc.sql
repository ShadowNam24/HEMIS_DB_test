-- =============================================
-- Function: FN_Update_ThongTinHopTacVoiToChuc
-- Mô tả: Cập nhật thông tin hợp tác với tổ chức theo ID
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_ThongTinHopTacVoiToChuc(
    p_ID INT,
    p_ThoiGianHopTacTu VARCHAR(10) DEFAULT NULL,
    p_ThoiGianHopTacDen VARCHAR(10) DEFAULT NULL,
    p_TenThoaThuan VARCHAR(500) DEFAULT NULL,
    p_ThongTinLienHeDoiTac TEXT DEFAULT NULL,
    p_MucTieu TEXT DEFAULT NULL,
    p_DonViTrienKhai VARCHAR(500) DEFAULT NULL,
    p_MaHinhThucHopTac INT DEFAULT NULL,
    p_SanPhamChinh TEXT DEFAULT NULL,
    p_MaHopTac VARCHAR(50) DEFAULT NULL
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
    
    IF NOT EXISTS (SELECT 1 FROM ThongTinHopTacVoiToChuc WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'ERROR|ID|Không tìm thấy bản ghi'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK =====
    IF p_MaHinhThucHopTac IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_HopTac WHERE Ma = p_MaHinhThucHopTac) THEN
        RETURN QUERY SELECT ('ERROR|MaHinhThucHopTac|Mã hình thức hợp tác ''' || p_MaHinhThucHopTac || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_MaHopTac IS NOT NULL AND TRIM(p_MaHopTac) != '' THEN
        IF NOT EXISTS (SELECT 1 FROM ToChucHopTacQuocTe WHERE MaHopTac = p_MaHopTac) THEN
            RETURN QUERY SELECT ('ERROR|MaHopTac|Mã hợp tác ''' || p_MaHopTac || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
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

    UPDATE ThongTinHopTacVoiToChuc SET
        ThoiGianHopTacTu = COALESCE(v_ThoiGianTuDate, ThoiGianHopTacTu),
        ThoiGianHopTacDen = COALESCE(v_ThoiGianDenDate, ThoiGianHopTacDen),
        TenThoaThuan = COALESCE(p_TenThoaThuan, TenThoaThuan),
        ThongTinLienHeDoiTac = COALESCE(p_ThongTinLienHeDoiTac, ThongTinLienHeDoiTac),
        MucTieu = COALESCE(p_MucTieu, MucTieu),
        DonViTrienKhai = COALESCE(p_DonViTrienKhai, DonViTrienKhai),
        MaHinhThucHopTac = COALESCE(p_MaHinhThucHopTac, MaHinhThucHopTac),
        SanPhamChinh = COALESCE(p_SanPhamChinh, SanPhamChinh),
        MaHopTac = COALESCE(p_MaHopTac, MaHopTac),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
