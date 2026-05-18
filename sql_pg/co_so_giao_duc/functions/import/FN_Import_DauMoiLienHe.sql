-- =============================================
-- Function: FN_Import_DauMoiLienHe
-- Mô tả: Import thông tin đầu mối liên hệ
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_DauMoiLienHe(
    p_Email VARCHAR(100),
    p_MaLoaiDauMoi INT DEFAULT NULL,
    p_HoTen VARCHAR(200) DEFAULT NULL,
    p_ChucVu VARCHAR(200) DEFAULT NULL,
    p_SoDienThoai VARCHAR(20) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_RecordID INT;
    v_Result VARCHAR(20);
BEGIN
    -- ===== VALIDATE REQUIRED FIELDS =====
    IF p_Email IS NULL OR TRIM(p_Email) = '' THEN
        RETURN QUERY SELECT 'ERROR|Email|Email không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FKs =====
    IF p_MaLoaiDauMoi IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_MaDauMoiLienHe WHERE Ma = p_MaLoaiDauMoi) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiDauMoi|Mã loại đầu mối ' || p_MaLoaiDauMoi || ' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    
    -- ===== INSERT =====
    INSERT INTO DauMoiLienHe (
        MaLoaiDauMoi, HoTen, ChucVu, SoDienThoai, Email
    ) VALUES (
        p_MaLoaiDauMoi, p_HoTen, p_ChucVu, p_SoDienThoai, p_Email
    )
    RETURNING ID INTO v_RecordID;
    v_Result := 'INSERTED';
    
    RETURN QUERY SELECT v_Result::VARCHAR(1000), v_RecordID;
EXCEPTION

    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
