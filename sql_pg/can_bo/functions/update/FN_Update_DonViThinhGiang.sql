-- =============================================
-- Function: FN_Update_DonViThinhGiang
-- Mô tả: Cập nhật thông tin đơn vị thỉnh giảng theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_DonViThinhGiang(
    p_DonViThinhGiangID INT,
    p_CanBoID INT DEFAULT NULL,
    p_TenDonViThinhGiang VARCHAR(500) DEFAULT NULL,
    p_SoHopDongThinhGiang VARCHAR(100) DEFAULT NULL,
    p_ThoiGianBatDau VARCHAR(10) DEFAULT NULL,
    p_ThoiGianKetThuc VARCHAR(10) DEFAULT NULL,
    p_ThamNienGiangDay INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ThoiGianBatDauDate DATE := NULL;
    v_ThoiGianKetThucDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM DonViThinhGiang WHERE ID = p_DonViThinhGiangID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_ThoiGianBatDau IS NOT NULL AND p_ThoiGianBatDau != '' THEN
        BEGIN
            v_ThoiGianBatDauDate := TO_DATE(p_ThoiGianBatDau, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|ThoiGianBatDau|Định dạng không hợp lệ: ''' || p_ThoiGianBatDau || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_ThoiGianKetThuc IS NOT NULL AND p_ThoiGianKetThuc != '' THEN
        BEGIN
            v_ThoiGianKetThucDate := TO_DATE(p_ThoiGianKetThuc, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|ThoiGianKetThuc|Định dạng không hợp lệ: ''' || p_ThoiGianKetThuc || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    UPDATE DonViThinhGiang SET
        CanBoID = COALESCE(p_CanBoID, CanBoID),
        TenDonViThinhGiang = COALESCE(p_TenDonViThinhGiang, TenDonViThinhGiang),
        SoHopDongThinhGiang = COALESCE(p_SoHopDongThinhGiang, SoHopDongThinhGiang),
        ThoiGianBatDau = COALESCE(v_ThoiGianBatDauDate, ThoiGianBatDau),
        ThoiGianKetThuc = COALESCE(v_ThoiGianKetThucDate, ThoiGianKetThuc),
        ThamNienGiangDay = COALESCE(p_ThamNienGiangDay, ThamNienGiangDay),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_DonViThinhGiangID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_DonViThinhGiangID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
