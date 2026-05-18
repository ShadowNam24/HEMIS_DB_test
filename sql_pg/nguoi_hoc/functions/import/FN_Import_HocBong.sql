-- =============================================
-- Function: FN_Import_HocBong
-- Mô tả: Import thông tin học bổng
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_HocBong(
    p_SoCCCD VARCHAR(20),
    p_TenHocBong VARCHAR(500) DEFAULT NULL,
    p_DonViTaiTro VARCHAR(500) DEFAULT NULL,
    p_ThoiGianTraoTang VARCHAR(10) DEFAULT NULL,
    p_MaLoaiHocBong INT DEFAULT NULL,
    p_GiaTriHocBong DECIMAL(18, 0) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NguoiHocID INT;
    v_ThoiGianTraoTangDate DATE := NULL;
    v_HocBongID INT;
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_SoCCCD IS NULL OR TRIM(p_SoCCCD) = '' THEN
        RETURN QUERY SELECT 'ERROR|SoCCCD|Số CCCD không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: NguoiHoc =====
    SELECT ID INTO v_NguoiHocID FROM NguoiHoc WHERE SoCCCD = p_SoCCCD;
    IF v_NguoiHocID IS NULL THEN
        RETURN QUERY SELECT ('ERROR|SoCCCD|Không tìm thấy người học với CCCD: ''' || p_SoCCCD || '''')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: MaLoaiHocBong (optional) =====
    IF p_MaLoaiHocBong IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_LoaiHocBong WHERE Ma = p_MaLoaiHocBong) THEN
            RETURN QUERY SELECT ('ERROR|MaLoaiHocBong|Mã loại học bổng ' || p_MaLoaiHocBong || ' không tồn tại trong DM_LoaiHocBong')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    -- ===== SAFE DATE CONVERSION =====
    IF p_ThoiGianTraoTang IS NOT NULL AND TRIM(p_ThoiGianTraoTang) != '' THEN
        BEGIN
            v_ThoiGianTraoTangDate := TO_DATE(p_ThoiGianTraoTang, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|ThoiGianTraoTang|Định dạng ngày trao tặng không hợp lệ: ''' || p_ThoiGianTraoTang || '''. Yêu cầu: dd/MM/yyyy')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    -- ===== INSERT =====
    INSERT INTO HocBong (NguoiHocID, TenHocBong, DonViTaiTro, ThoiGianTraoTang, MaLoaiHocBong, GiaTriHocBong)
    VALUES (v_NguoiHocID, p_TenHocBong, p_DonViTaiTro, v_ThoiGianTraoTangDate, p_MaLoaiHocBong, p_GiaTriHocBong)
    RETURNING ID INTO v_HocBongID;
    
    RETURN QUERY SELECT 'INSERTED'::VARCHAR(1000), v_HocBongID;
EXCEPTION
    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
