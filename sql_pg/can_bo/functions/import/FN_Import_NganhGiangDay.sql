-- =============================================
-- Function: FN_Import_NganhGiangDay
-- Mô tả: Import ngành giảng dạy
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_NganhGiangDay(
    p_HoVaTen VARCHAR(200),
    p_SoCCCD VARCHAR(20),
    p_MaTrinhDoGiangDay INT,
    p_MaNganhGiangDay VARCHAR(20),
    p_LaNganhChinh VARCHAR(10) DEFAULT NULL,         -- 'Có'/'Không'
    p_DonViThinhGiang VARCHAR(500) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_CanBoID INT;
    v_HoVaTenDB VARCHAR(200);
    v_LaNganhChinh BOOLEAN := FALSE;
    v_ExportResult VARCHAR(20);
    v_NganhGiangDayID INT;
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_SoCCCD IS NULL OR TRIM(p_SoCCCD) = '' THEN
        RETURN QUERY SELECT 'ERROR|SoCCCD|Số CCCD không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: CanBo =====
    SELECT ID, Ho || ' ' || Ten INTO v_CanBoID, v_HoVaTenDB FROM CanBo WHERE SoCCCD = p_SoCCCD;
    IF v_CanBoID IS NULL THEN
        RETURN QUERY SELECT 'ERROR|SoCCCD|Không tìm thấy cán bộ'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE: Đối chiếu họ tên =====
    IF p_HoVaTen IS NOT NULL AND v_HoVaTenDB != p_HoVaTen THEN
        RETURN QUERY SELECT 'ERROR|HoVaTen|Họ tên không khớp!'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FKs =====
    IF p_MaTrinhDoGiangDay IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_TrinhDoDaoTao WHERE Ma = p_MaTrinhDoGiangDay) THEN
        RETURN QUERY SELECT 'ERROR|MaTrinhDoGiangDay|Mã trình độ giảng dạy không tồn tại'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaNganhGiangDay IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_NganhDaoTao WHERE Ma = p_MaNganhGiangDay) THEN
        RETURN QUERY SELECT 'ERROR|MaNganhGiangDay|Mã ngành giảng dạy không tồn tại'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== BOOLEAN CONVERSION =====
    v_LaNganhChinh := (UPPER(TRIM(COALESCE(p_LaNganhChinh, ''))) = 'CÓ');
    
    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM NganhGiangDay WHERE CanBoID = v_CanBoID AND MaNganhGiangDay = p_MaNganhGiangDay) THEN
        UPDATE NganhGiangDay SET
            MaTrinhDoGiangDay = p_MaTrinhDoGiangDay, LaNganhChinh = v_LaNganhChinh,
            DonViThinhGiang = p_DonViThinhGiang, UpdatedAt = CURRENT_TIMESTAMP
        WHERE CanBoID = v_CanBoID AND MaNganhGiangDay = p_MaNganhGiangDay;
        
        SELECT ID INTO v_NganhGiangDayID FROM NganhGiangDay WHERE CanBoID = v_CanBoID AND MaNganhGiangDay = p_MaNganhGiangDay;
        v_ExportResult := 'UPDATED';
    ELSE
        INSERT INTO NganhGiangDay (CanBoID, MaTrinhDoGiangDay, MaNganhGiangDay, LaNganhChinh, DonViThinhGiang)
        VALUES (v_CanBoID, p_MaTrinhDoGiangDay, p_MaNganhGiangDay, v_LaNganhChinh, p_DonViThinhGiang)
        RETURNING ID INTO v_NganhGiangDayID;
        v_ExportResult := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_NganhGiangDayID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
