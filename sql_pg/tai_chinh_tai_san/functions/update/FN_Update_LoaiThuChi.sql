-- =============================================
-- Function: FN_Update_LoaiThuChi
-- Mô tả: Cập nhật thông tin loại thu chi theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_LoaiThuChi(
    p_ID INT,
    p_MaLoaiThuChi VARCHAR(50) DEFAULT NULL,
    p_MaPhanLoai INT DEFAULT NULL,
    p_TenLoaiThuChi VARCHAR(500) DEFAULT NULL,
    p_MoTa TEXT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF p_ID IS NULL THEN
        RETURN QUERY SELECT 'ERROR|ID|ID không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF NOT EXISTS (SELECT 1 FROM LoaiThuChi WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'ERROR|ID|Không tìm thấy bản ghi'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaPhanLoai IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_PhanLoaiThu WHERE Ma = p_MaPhanLoai) THEN
            RETURN QUERY SELECT ('ERROR|MaPhanLoai|Không tìm thấy phân loại với mã: ' || p_MaPhanLoai)::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    UPDATE LoaiThuChi SET
        MaLoaiThuChi = COALESCE(p_MaLoaiThuChi, MaLoaiThuChi),
        MaPhanLoai = COALESCE(p_MaPhanLoai, MaPhanLoai),
        TenLoaiThuChi = COALESCE(p_TenLoaiThuChi, TenLoaiThuChi),
        MoTa = COALESCE(p_MoTa, MoTa),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;
    
    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN unique_violation THEN
        RETURN QUERY SELECT ('ERROR|unique|Vi phạm ràng buộc duy nhất: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
