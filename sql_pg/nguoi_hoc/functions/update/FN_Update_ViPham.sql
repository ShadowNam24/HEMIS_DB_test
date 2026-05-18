-- =============================================
-- Function: FN_Update_ViPham
-- Mô tả: Cập nhật thông tin vi phạm theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_ViPham(
    p_ViPhamID INT,
    p_NguoiHocID INT DEFAULT NULL,
    p_ThoiGianViPham VARCHAR(10) DEFAULT NULL,
    p_NoiDungViPham VARCHAR(1000) DEFAULT NULL,
    p_HinhThucXuLy VARCHAR(500) DEFAULT NULL,
    p_MaLoaiViPham VARCHAR(2) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ThoiGianViPhamDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM ViPham WHERE ID = p_ViPhamID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_ThoiGianViPham IS NOT NULL AND p_ThoiGianViPham != '' THEN
        v_ThoiGianViPhamDate := TO_DATE(p_ThoiGianViPham, 'DD/MM/YYYY');
    END IF;

    UPDATE ViPham SET
        NguoiHocID = COALESCE(p_NguoiHocID, NguoiHocID),
        ThoiGianViPham = COALESCE(v_ThoiGianViPhamDate, ThoiGianViPham),
        NoiDungViPham = COALESCE(p_NoiDungViPham, NoiDungViPham),
        HinhThucXuLy = COALESCE(p_HinhThucXuLy, HinhThucXuLy),
        MaLoaiViPham = COALESCE(p_MaLoaiViPham, MaLoaiViPham),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ViPhamID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ViPhamID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
