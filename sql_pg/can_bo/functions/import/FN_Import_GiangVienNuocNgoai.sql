-- =============================================
-- Function: FN_Import_GiangVienNuocNgoai
-- Mô tả: Import thông tin giảng viên nước ngoài
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_GiangVienNuocNgoai(
    p_HoVaTen VARCHAR(200),
    p_SoCCCD VARCHAR(20),
    p_MaNoiDungHoatDongTaiVN INT,
    p_CoQuanChuQuanNuocNgoai VARCHAR(500) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_CanBoID INT;
    v_HoVaTenDB VARCHAR(200);
    v_ExportResult VARCHAR(20);
    v_GiangVienNuocNgoaiID INT;
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_SoCCCD IS NULL OR TRIM(p_SoCCCD) = '' THEN
        RETURN QUERY SELECT 'ERROR|SoCCCD|Số CCCD không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: CanBo =====
    SELECT ID, Ho || ' ' || Ten INTO v_CanBoID, v_HoVaTenDB FROM CanBo WHERE SoCCCD = p_SoCCCD;
    IF v_CanBoID IS NULL THEN
        RETURN QUERY SELECT ('ERROR|SoCCCD|Không tìm thấy cán bộ với CCCD: ''' || p_SoCCCD || '''')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE: Đối chiếu họ tên =====
    IF p_HoVaTen IS NOT NULL AND v_HoVaTenDB != p_HoVaTen THEN
        RETURN QUERY SELECT 'ERROR|HoVaTen|Họ tên không khớp!'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK =====
    IF p_MaNoiDungHoatDongTaiVN IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_NoiDungHoatDongTaiVN WHERE Ma = p_MaNoiDungHoatDongTaiVN) THEN
        RETURN QUERY SELECT 'ERROR|MaNoiDungHoatDongTaiVN|Mã nội dung hoạt động không tồn tại'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM GiangVienNuocNgoai WHERE CanBoID = v_CanBoID) THEN
        UPDATE GiangVienNuocNgoai SET
            CoQuanChuQuanNuocNgoai = p_CoQuanChuQuanNuocNgoai,
            MaNoiDungHoatDongTaiVN = p_MaNoiDungHoatDongTaiVN,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE CanBoID = v_CanBoID;
        
        SELECT ID INTO v_GiangVienNuocNgoaiID FROM GiangVienNuocNgoai WHERE CanBoID = v_CanBoID;
        v_ExportResult := 'UPDATED';
    ELSE
        INSERT INTO GiangVienNuocNgoai (CanBoID, CoQuanChuQuanNuocNgoai, MaNoiDungHoatDongTaiVN)
        VALUES (v_CanBoID, p_CoQuanChuQuanNuocNgoai, p_MaNoiDungHoatDongTaiVN)
        RETURNING ID INTO v_GiangVienNuocNgoaiID;
        v_ExportResult := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_GiangVienNuocNgoaiID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
