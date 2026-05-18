-- =============================================
-- Function: FN_Update_ChiTietThuChi
-- Mô tả: Cập nhật chi tiết khoản thu chi theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_ChiTietThuChi(
    p_ID INT,
    p_MaLoaiThuChi VARCHAR(50) DEFAULT NULL,
    p_TenKhoanThuChi VARCHAR(500) DEFAULT NULL,
    p_NamTaiChinh INT DEFAULT NULL,
    p_SoTien DECIMAL(18,2) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF p_ID IS NULL THEN
        RETURN QUERY SELECT 'ERROR|ID|ID không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF NOT EXISTS (SELECT 1 FROM ChiTietThuChi WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'ERROR|ID|Không tìm thấy bản ghi'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_MaLoaiThuChi IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM LoaiThuChi WHERE MaLoaiThuChi = p_MaLoaiThuChi) THEN
            RETURN QUERY SELECT ('ERROR|MaLoaiThuChi|Không tìm thấy loại thu chi với mã: ''' || p_MaLoaiThuChi || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    UPDATE ChiTietThuChi SET
        MaLoaiThuChi = COALESCE(p_MaLoaiThuChi, MaLoaiThuChi),
        TenKhoanThuChi = COALESCE(p_TenKhoanThuChi, TenKhoanThuChi),
        NamTaiChinh = COALESCE(p_NamTaiChinh, NamTaiChinh),
        SoTien = COALESCE(p_SoTien, SoTien),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;
    
    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN unique_violation THEN
        RETURN QUERY SELECT ('ERROR|unique|Vi phạm ràng buộc duy nhất: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
