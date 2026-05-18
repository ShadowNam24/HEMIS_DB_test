-- =============================================
-- Function: FN_Update_NganhGiangDay
-- Mô tả: Cập nhật thông tin ngành giảng dạy theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_NganhGiangDay(
    p_NganhGiangDayID INT,
    p_CanBoID INT DEFAULT NULL,
    p_MaTrinhDoGiangDay INT DEFAULT NULL,
    p_MaNganhGiangDay VARCHAR(20) DEFAULT NULL,
    p_LaNganhChinh VARCHAR(10) DEFAULT NULL,        -- 'Có'/'Không'
    p_DonViThinhGiang VARCHAR(500) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_LaNganhChinh BOOLEAN;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM NganhGiangDay WHERE ID = p_NganhGiangDayID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_LaNganhChinh IS NOT NULL THEN
        v_LaNganhChinh := (UPPER(TRIM(p_LaNganhChinh)) = 'CÓ');
    END IF;

    UPDATE NganhGiangDay SET
        CanBoID = COALESCE(p_CanBoID, CanBoID),
        MaTrinhDoGiangDay = COALESCE(p_MaTrinhDoGiangDay, MaTrinhDoGiangDay),
        MaNganhGiangDay = COALESCE(p_MaNganhGiangDay, MaNganhGiangDay),
        LaNganhChinh = COALESCE(v_LaNganhChinh, LaNganhChinh),
        DonViThinhGiang = COALESCE(p_DonViThinhGiang, DonViThinhGiang),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_NganhGiangDayID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_NganhGiangDayID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
