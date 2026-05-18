-- =============================================
-- Function: FN_Update_HocBong
-- Mô tả: Cập nhật thông tin học bổng theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_HocBong(
    p_HocBongID INT,
    p_NguoiHocID INT DEFAULT NULL,
    p_TenHocBong VARCHAR(500) DEFAULT NULL,
    p_DonViTaiTro VARCHAR(500) DEFAULT NULL,
    p_ThoiGianTraoTang VARCHAR(10) DEFAULT NULL,
    p_MaLoaiHocBong INT DEFAULT NULL,
    p_GiaTriHocBong DECIMAL(18, 0) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ThoiGianTraoTangDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM HocBong WHERE ID = p_HocBongID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_ThoiGianTraoTang IS NOT NULL AND p_ThoiGianTraoTang != '' THEN
        v_ThoiGianTraoTangDate := TO_DATE(p_ThoiGianTraoTang, 'DD/MM/YYYY');
    END IF;

    UPDATE HocBong SET
        NguoiHocID = COALESCE(p_NguoiHocID, NguoiHocID),
        TenHocBong = COALESCE(p_TenHocBong, TenHocBong),
        DonViTaiTro = COALESCE(p_DonViTaiTro, DonViTaiTro),
        ThoiGianTraoTang = COALESCE(v_ThoiGianTraoTangDate, ThoiGianTraoTang),
        MaLoaiHocBong = COALESCE(p_MaLoaiHocBong, MaLoaiHocBong),
        GiaTriHocBong = COALESCE(p_GiaTriHocBong, GiaTriHocBong),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_HocBongID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_HocBongID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
