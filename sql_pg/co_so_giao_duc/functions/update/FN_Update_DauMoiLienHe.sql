-- =============================================
-- Function: FN_Update_DauMoiLienHe
-- Mô tả: Cập nhật thông tin đầu mối liên hệ theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_DauMoiLienHe(
    p_ID INT,
    p_MaLoaiDauMoi INT DEFAULT NULL,
    p_HoTen VARCHAR(200) DEFAULT NULL,
    p_ChucVu VARCHAR(200) DEFAULT NULL,
    p_SoDienThoai VARCHAR(20) DEFAULT NULL,
    p_Email VARCHAR(100) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM DauMoiLienHe WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- Validate FKs
    IF p_MaLoaiDauMoi IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_MaDauMoiLienHe WHERE Ma = p_MaLoaiDauMoi) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiDauMoi|Mã loại đầu mối ' || p_MaLoaiDauMoi || ' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    UPDATE DauMoiLienHe SET
        MaLoaiDauMoi = COALESCE(p_MaLoaiDauMoi, MaLoaiDauMoi),
        HoTen = COALESCE(p_HoTen, HoTen),
        ChucVu = COALESCE(p_ChucVu, ChucVu),
        SoDienThoai = COALESCE(p_SoDienThoai, SoDienThoai),
        Email = COALESCE(p_Email, Email),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION

    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
