-- =============================================
-- Function: FN_Import_DonViThinhGiang
-- Mô tả: Import đơn vị thỉnh giảng
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_DonViThinhGiang(
    p_HoVaTen VARCHAR(200),
    p_SoCCCD VARCHAR(20),
    p_ThoiGianBatDau VARCHAR(10),
    p_ThoiGianKetThuc VARCHAR(10),
    p_ThamNienGiangDay INT,
    p_TenDonViThinhGiang VARCHAR(500) DEFAULT NULL,
    p_SoHopDongThinhGiang VARCHAR(100) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_CanBoID INT;
    v_HoVaTenDB VARCHAR(200);
    v_ThoiGianBatDauDate DATE;
    v_ThoiGianKetThucDate DATE;
    v_DonViThinhGiangID INT;
BEGIN
    IF p_SoCCCD IS NULL OR TRIM(p_SoCCCD) = '' THEN
        RETURN QUERY SELECT 'ERROR|SoCCCD|Số CCCD không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    SELECT ID, Ho || ' ' || Ten INTO v_CanBoID, v_HoVaTenDB FROM CanBo WHERE SoCCCD = p_SoCCCD;
    IF v_CanBoID IS NULL THEN
        RETURN QUERY SELECT 'ERROR|SoCCCD|Không tìm thấy cán bộ'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_HoVaTen IS NOT NULL AND v_HoVaTenDB != p_HoVaTen THEN
        RETURN QUERY SELECT 'ERROR|HoVaTen|Họ tên không khớp!'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    BEGIN v_ThoiGianBatDauDate := TO_DATE(p_ThoiGianBatDau, 'DD/MM/YYYY');
    EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT 'ERROR|ThoiGianBatDau|Định dạng không hợp lệ'::VARCHAR(1000), NULL::INT; RETURN; END;
    
    BEGIN v_ThoiGianKetThucDate := TO_DATE(p_ThoiGianKetThuc, 'DD/MM/YYYY');
    EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT 'ERROR|ThoiGianKetThuc|Định dạng không hợp lệ'::VARCHAR(1000), NULL::INT; RETURN; END;
    
    INSERT INTO DonViThinhGiang (CanBoID, TenDonViThinhGiang, SoHopDongThinhGiang, ThoiGianBatDau, ThoiGianKetThuc, ThamNienGiangDay)
    VALUES (v_CanBoID, p_TenDonViThinhGiang, p_SoHopDongThinhGiang, v_ThoiGianBatDauDate, v_ThoiGianKetThucDate, p_ThamNienGiangDay)
    RETURNING ID INTO v_DonViThinhGiangID;
    
    RETURN QUERY SELECT 'INSERTED'::VARCHAR(1000), v_DonViThinhGiangID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
