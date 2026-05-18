-- =============================================
-- Function: FN_Update_ViecLamSauTotNghiep
-- Mô tả: Cập nhật thông tin việc làm sau tốt nghiệp theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_ViecLamSauTotNghiep(
    p_ViecLamID INT,
    p_NguoiHocID INT DEFAULT NULL,
    p_TenDonViCapBang VARCHAR(500) DEFAULT NULL,
    p_DonViTuyenDung VARCHAR(500) DEFAULT NULL,
    p_MaHinhThucTuyenDung INT DEFAULT NULL,
    p_ThoiGianTuyenDung VARCHAR(10) DEFAULT NULL,
    p_MaViTriViecLam INT DEFAULT NULL,
    p_MucLuongKhoiDiem DECIMAL(18, 0) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ThoiGianTuyenDungDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM ViecLamSauTotNghiep WHERE ID = p_ViecLamID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_ThoiGianTuyenDung IS NOT NULL AND p_ThoiGianTuyenDung != '' THEN
        v_ThoiGianTuyenDungDate := TO_DATE(p_ThoiGianTuyenDung, 'DD/MM/YYYY');
    END IF;

    UPDATE ViecLamSauTotNghiep SET
        NguoiHocID = COALESCE(p_NguoiHocID, NguoiHocID),
        TenDonViCapBang = COALESCE(p_TenDonViCapBang, TenDonViCapBang),
        DonViTuyenDung = COALESCE(p_DonViTuyenDung, DonViTuyenDung),
        MaHinhThucTuyenDung = COALESCE(p_MaHinhThucTuyenDung, MaHinhThucTuyenDung),
        ThoiGianTuyenDung = COALESCE(v_ThoiGianTuyenDungDate, ThoiGianTuyenDung),
        MaViTriViecLam = COALESCE(p_MaViTriViecLam, MaViTriViecLam),
        MucLuongKhoiDiem = COALESCE(p_MucLuongKhoiDiem, MucLuongKhoiDiem),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ViecLamID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ViecLamID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
