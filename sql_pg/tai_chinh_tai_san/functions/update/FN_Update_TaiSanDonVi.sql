-- =============================================
-- Function: FN_Update_TaiSanDonVi
-- Mô tả: Cập nhật tài sản đơn vị theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_TaiSanDonVi(
    p_ID INT,
    p_MaLoaiTaiSan VARCHAR(50) DEFAULT NULL,
    p_TenLoaiTaiSan VARCHAR(500) DEFAULT NULL,
    p_MoTa TEXT DEFAULT NULL,
    p_NamTaiChinh INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF p_ID IS NULL THEN
        RETURN QUERY SELECT 'ERROR|ID|ID không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF NOT EXISTS (SELECT 1 FROM TaiSanDonVi WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'ERROR|ID|Không tìm thấy bản ghi'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    UPDATE TaiSanDonVi SET
        MaLoaiTaiSan = COALESCE(p_MaLoaiTaiSan, MaLoaiTaiSan),
        TenLoaiTaiSan = COALESCE(p_TenLoaiTaiSan, TenLoaiTaiSan),
        MoTa = COALESCE(p_MoTa, MoTa),
        NamTaiChinh = COALESCE(p_NamTaiChinh, NamTaiChinh),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;
    
    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN unique_violation THEN
        RETURN QUERY SELECT ('ERROR|unique|Vi phạm ràng buộc duy nhất: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
