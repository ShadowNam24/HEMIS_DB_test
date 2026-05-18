-- =============================================
-- Function: FN_Update_DonViLienKetDaoTao
-- Mô tả: Cập nhật thông tin đơn vị liên kết đào tạo theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_DonViLienKetDaoTao(
    p_ID INT,
    p_MaDonViLienKet VARCHAR(50) DEFAULT NULL,
    p_TenDonViLienKet VARCHAR(500) DEFAULT NULL,
    p_DiaChi VARCHAR(500) DEFAULT NULL,
    p_DienThoai VARCHAR(20) DEFAULT NULL,
    p_MaLoaiLienKet VARCHAR(2) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM DonViLienKetDaoTao WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- Validate FKs
    IF p_MaLoaiLienKet IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_LoaiLienKet WHERE Ma = p_MaLoaiLienKet) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiLienKet|Mã loại liên kết ''' || p_MaLoaiLienKet || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    UPDATE DonViLienKetDaoTao SET
        MaDonViLienKet = COALESCE(p_MaDonViLienKet, MaDonViLienKet),
        TenDonViLienKet = COALESCE(p_TenDonViLienKet, TenDonViLienKet),
        DiaChi = COALESCE(p_DiaChi, DiaChi),
        DienThoai = COALESCE(p_DienThoai, DienThoai),
        MaLoaiLienKet = COALESCE(p_MaLoaiLienKet, MaLoaiLienKet),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
