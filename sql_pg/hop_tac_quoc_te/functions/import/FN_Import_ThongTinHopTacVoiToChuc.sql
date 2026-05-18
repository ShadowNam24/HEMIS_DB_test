-- =============================================
-- Function: FN_Import_ThongTinHopTacVoiToChuc
-- Mô tả: Import thông tin hợp tác với tổ chức
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_ThongTinHopTacVoiToChuc(
    p_MaHopTac VARCHAR(50),
    p_ThoiGianHopTacTu VARCHAR(10),
    p_ThoiGianHopTacDen VARCHAR(10) DEFAULT NULL,
    p_TenThoaThuan VARCHAR(500) DEFAULT NULL,
    p_ThongTinLienHeDoiTac TEXT DEFAULT NULL,
    p_MucTieu TEXT DEFAULT NULL,
    p_DonViTrienKhai VARCHAR(500) DEFAULT NULL,
    p_MaHinhThucHopTac INT DEFAULT NULL,
    p_SanPhamChinh TEXT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ThoiGianTuDate DATE;
    v_ThoiGianDenDate DATE := NULL;
    v_ID INT;
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaHopTac IS NULL OR TRIM(p_MaHopTac) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaHopTac|Mã hợp tác không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_ThoiGianHopTacTu IS NULL OR TRIM(p_ThoiGianHopTacTu) = '' THEN
        RETURN QUERY SELECT 'ERROR|ThoiGianHopTacTu|Thời gian hợp tác từ không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK =====
    IF NOT EXISTS (SELECT 1 FROM ToChucHopTacQuocTe WHERE MaHopTac = p_MaHopTac) THEN
        RETURN QUERY SELECT ('ERROR|MaHopTac|Không tìm thấy tổ chức: ''' || p_MaHopTac || '''')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaHinhThucHopTac IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_HopTac WHERE Ma = p_MaHinhThucHopTac) THEN
        RETURN QUERY SELECT ('ERROR|MaHinhThucHopTac|Mã hình thức hợp tác ''' || p_MaHinhThucHopTac || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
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
    
    -- ===== INSERT =====
    INSERT INTO ThongTinHopTacVoiToChuc (
        MaHopTac, ThoiGianHopTacTu, ThoiGianHopTacDen, TenThoaThuan, 
        ThongTinLienHeDoiTac, MucTieu, DonViTrienKhai, MaHinhThucHopTac, SanPhamChinh
    )
    VALUES (
        p_MaHopTac, v_ThoiGianTuDate, v_ThoiGianDenDate, p_TenThoaThuan,
        p_ThongTinLienHeDoiTac, p_MucTieu, p_DonViTrienKhai, p_MaHinhThucHopTac, p_SanPhamChinh
    )
    RETURNING ID INTO v_ID;

    RETURN QUERY SELECT 'INSERTED'::VARCHAR(1000), v_ID;
EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
