-- =============================================
-- Function: FN_Import_ChiTietThuChi
-- Mô tả: Import chi tiết khoản thu chi (II. CTTHUCHI)
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_ChiTietThuChi(
    p_MaLoaiThuChi VARCHAR(50),
    p_TenKhoanThuChi VARCHAR(500),
    p_NamTaiChinh INT,
    p_SoTien DECIMAL(18,2)
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ID INT;
    v_Result VARCHAR(50);
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaLoaiThuChi IS NULL OR TRIM(p_MaLoaiThuChi) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaLoaiThuChi|Mã loại thu chi không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_TenKhoanThuChi IS NULL OR TRIM(p_TenKhoanThuChi) = '' THEN
        RETURN QUERY SELECT 'ERROR|TenKhoanThuChi|Tên khoản thu chi không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_NamTaiChinh IS NULL THEN
        RETURN QUERY SELECT 'ERROR|NamTaiChinh|Năm tài chính không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_SoTien IS NULL THEN
        RETURN QUERY SELECT 'ERROR|SoTien|Số tiền không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: LoaiThuChi =====
    IF NOT EXISTS (SELECT 1 FROM LoaiThuChi WHERE MaLoaiThuChi = p_MaLoaiThuChi) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiThuChi|Không tìm thấy loại thu chi: ''' || p_MaLoaiThuChi || '''')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== UPSERT (theo MaLoaiThuChi + TenKhoanThuChi + NamTaiChinh) =====
    IF EXISTS (SELECT 1 FROM ChiTietThuChi WHERE MaLoaiThuChi = p_MaLoaiThuChi AND TenKhoanThuChi = p_TenKhoanThuChi AND NamTaiChinh = p_NamTaiChinh) THEN
        UPDATE ChiTietThuChi SET
            SoTien = p_SoTien,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaLoaiThuChi = p_MaLoaiThuChi AND TenKhoanThuChi = p_TenKhoanThuChi AND NamTaiChinh = p_NamTaiChinh;
        
        SELECT ID INTO v_ID FROM ChiTietThuChi WHERE MaLoaiThuChi = p_MaLoaiThuChi AND TenKhoanThuChi = p_TenKhoanThuChi AND NamTaiChinh = p_NamTaiChinh;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO ChiTietThuChi (MaLoaiThuChi, TenKhoanThuChi, NamTaiChinh, SoTien)
        VALUES (p_MaLoaiThuChi, p_TenKhoanThuChi, p_NamTaiChinh, p_SoTien)
        RETURNING ID INTO v_ID;
        v_Result := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_Result::VARCHAR(1000), v_ID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
