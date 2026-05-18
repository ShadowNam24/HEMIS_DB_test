-- =============================================
-- Function: FN_Import_VayTinDung
-- Mô tả: Import thông tin vay tín dụng
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_VayTinDung(
    p_SoCCCD VARCHAR(20),
    p_SoTienDuocVay DECIMAL(18, 0),
    p_NgayVay VARCHAR(10),
    p_ThoiHanVay INT,  -- Số tháng
    p_TenToChucTinDung VARCHAR(500) DEFAULT NULL,
    p_DiaChi VARCHAR(500) DEFAULT NULL,
    p_MaTinhTrangVay INT DEFAULT NULL  -- 1: Có (còn vay), 2: Không (đã trả)
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NguoiHocID INT;
    v_NgayVayDate DATE;
    v_VayTinDungID INT;
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_SoCCCD IS NULL OR TRIM(p_SoCCCD) = '' THEN
        RETURN QUERY SELECT 'ERROR|SoCCCD|Số CCCD không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_SoTienDuocVay IS NULL THEN
        RETURN QUERY SELECT 'ERROR|SoTienDuocVay|Số tiền được vay không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_NgayVay IS NULL OR TRIM(p_NgayVay) = '' THEN
        RETURN QUERY SELECT 'ERROR|NgayVay|Ngày vay không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_ThoiHanVay IS NULL THEN
        RETURN QUERY SELECT 'ERROR|ThoiHanVay|Thời hạn vay không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: NguoiHoc =====
    SELECT ID INTO v_NguoiHocID FROM NguoiHoc WHERE SoCCCD = p_SoCCCD;
    IF v_NguoiHocID IS NULL THEN
        RETURN QUERY SELECT ('ERROR|SoCCCD|Không tìm thấy người học với CCCD: ''' || p_SoCCCD || '''')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: MaTinhTrangVay (optional, must be 1 or 2) =====
    IF p_MaTinhTrangVay IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_LuaChon WHERE Ma = p_MaTinhTrangVay) THEN
            RETURN QUERY SELECT ('ERROR|MaTinhTrangVay|Mã tình trạng vay ' || p_MaTinhTrangVay || ' không hợp lệ. Chỉ chấp nhận: 1 (Có - còn vay) hoặc 2 (Không - đã trả)')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    -- ===== SAFE DATE CONVERSION =====
    BEGIN
        v_NgayVayDate := TO_DATE(p_NgayVay, 'DD/MM/YYYY');
    EXCEPTION WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|NgayVay|Định dạng ngày vay không hợp lệ: ''' || p_NgayVay || '''. Yêu cầu: dd/MM/yyyy')::VARCHAR(1000), NULL::INT;
        RETURN;
    END;
    
    -- ===== INSERT =====
    INSERT INTO VayTinDung (
        NguoiHocID, SoTienDuocVay, TenToChucTinDung, NgayVay,
        DiaChi, ThoiHanVay, MaTinhTrangVay
    ) VALUES (
        v_NguoiHocID, p_SoTienDuocVay, p_TenToChucTinDung, v_NgayVayDate,
        p_DiaChi, p_ThoiHanVay, p_MaTinhTrangVay
    )
    RETURNING ID INTO v_VayTinDungID;
    
    RETURN QUERY SELECT 'INSERTED'::VARCHAR(1000), v_VayTinDungID;
EXCEPTION
    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
