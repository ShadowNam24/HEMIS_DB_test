-- =============================================
-- Function: FN_Import_DonViLienKetDaoTao
-- Mô tả: Import thông tin đơn vị liên kết đào tạo
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_DonViLienKetDaoTao(
    p_MaDonViLienKet VARCHAR(50),
    p_TenDonViLienKet VARCHAR(500),
    p_DiaChi VARCHAR(500) DEFAULT NULL,
    p_DienThoai VARCHAR(20) DEFAULT NULL,
    p_MaLoaiLienKet VARCHAR(2) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_RecordID INT;
    v_Result VARCHAR(20);
BEGIN
    -- ===== VALIDATE REQUIRED FIELDS =====
    IF p_MaDonViLienKet IS NULL OR TRIM(p_MaDonViLienKet) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaDonViLienKet|Mã đơn vị liên kết không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_TenDonViLienKet IS NULL OR TRIM(p_TenDonViLienKet) = '' THEN
        RETURN QUERY SELECT 'ERROR|TenDonViLienKet|Tên đơn vị liên kết không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FKs =====
    IF p_MaLoaiLienKet IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_LoaiLienKet WHERE Ma = p_MaLoaiLienKet) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiLienKet|Mã loại liên kết ''' || p_MaLoaiLienKet || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== UPSERT LOGIC =====
    IF EXISTS (SELECT 1 FROM DonViLienKetDaoTao WHERE MaDonViLienKet = p_MaDonViLienKet) THEN
        UPDATE DonViLienKetDaoTao SET
            TenDonViLienKet = p_TenDonViLienKet,
            DiaChi = p_DiaChi,
            DienThoai = p_DienThoai,
            MaLoaiLienKet = p_MaLoaiLienKet,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaDonViLienKet = p_MaDonViLienKet;
        
        SELECT ID INTO v_RecordID FROM DonViLienKetDaoTao WHERE MaDonViLienKet = p_MaDonViLienKet;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO DonViLienKetDaoTao (
            MaDonViLienKet, TenDonViLienKet, DiaChi, DienThoai, MaLoaiLienKet
        ) VALUES (
            p_MaDonViLienKet, p_TenDonViLienKet, p_DiaChi, p_DienThoai, p_MaLoaiLienKet
        )
        RETURNING ID INTO v_RecordID;
        v_Result := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_Result::VARCHAR(1000), v_RecordID;
EXCEPTION
    WHEN unique_violation THEN
        RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu (Mã đơn vị đã tồn tại): ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
