-- =============================================
-- Function: FN_Update_VayTinDung
-- Mô tả: Cập nhật thông tin vay tín dụng theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_VayTinDung(
    p_VayTinDungID INT,
    p_NguoiHocID INT DEFAULT NULL,
    p_SoTienDuocVay DECIMAL(18, 0) DEFAULT NULL,
    p_TenToChucTinDung VARCHAR(500) DEFAULT NULL,
    p_NgayVay VARCHAR(10) DEFAULT NULL,
    p_DiaChi VARCHAR(500) DEFAULT NULL,
    p_ThoiHanVay INT DEFAULT NULL,
    p_MaTinhTrangVay INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayVayDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM VayTinDung WHERE ID = p_VayTinDungID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_NgayVay IS NOT NULL AND p_NgayVay != '' THEN
        v_NgayVayDate := TO_DATE(p_NgayVay, 'DD/MM/YYYY');
    END IF;

    UPDATE VayTinDung SET
        NguoiHocID = COALESCE(p_NguoiHocID, NguoiHocID),
        SoTienDuocVay = COALESCE(p_SoTienDuocVay, SoTienDuocVay),
        TenToChucTinDung = COALESCE(p_TenToChucTinDung, TenToChucTinDung),
        NgayVay = COALESCE(v_NgayVayDate, NgayVay),
        DiaChi = COALESCE(p_DiaChi, DiaChi),
        ThoiHanVay = COALESCE(p_ThoiHanVay, ThoiHanVay),
        MaTinhTrangVay = COALESCE(p_MaTinhTrangVay, MaTinhTrangVay),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_VayTinDungID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_VayTinDungID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
