-- =============================================
-- Function: FN_Import_ViecLamSauTotNghiep
-- Mô tả: Import thông tin việc làm sau tốt nghiệp
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_ViecLamSauTotNghiep(
    p_SoCCCD VARCHAR(20),
    p_ThoiGianTuyenDung VARCHAR(10),
    p_MaViTriViecLam INT,
    p_TenDonViCapBang VARCHAR(500) DEFAULT NULL,
    p_DonViTuyenDung VARCHAR(500) DEFAULT NULL,
    p_MaHinhThucTuyenDung INT DEFAULT NULL,
    p_MucLuongKhoiDiem DECIMAL(18, 0) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NguoiHocID INT;
    v_ThoiGianTuyenDungDate DATE;
    v_ViecLamID INT;
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_SoCCCD IS NULL OR TRIM(p_SoCCCD) = '' THEN
        RETURN QUERY SELECT 'ERROR|SoCCCD|Số CCCD không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_ThoiGianTuyenDung IS NULL OR TRIM(p_ThoiGianTuyenDung) = '' THEN
        RETURN QUERY SELECT 'ERROR|ThoiGianTuyenDung|Thời gian tuyển dụng không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaViTriViecLam IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaViTriViecLam|Mã vị trí việc làm không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: NguoiHoc =====
    SELECT ID INTO v_NguoiHocID FROM NguoiHoc WHERE SoCCCD = p_SoCCCD;
    IF v_NguoiHocID IS NULL THEN
        RETURN QUERY SELECT ('ERROR|SoCCCD|Không tìm thấy người học với CCCD: ''' || p_SoCCCD || '''')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: MaViTriViecLam =====
    IF NOT EXISTS (SELECT 1 FROM DM_ViTriViecLam WHERE Ma = p_MaViTriViecLam) THEN
        RETURN QUERY SELECT ('ERROR|MaViTriViecLam|Mã vị trí việc làm ' || p_MaViTriViecLam || ' không tồn tại trong DM_ViTriViecLam')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: MaHinhThucTuyenDung (optional) =====
    IF p_MaHinhThucTuyenDung IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_HinhThucTuyenDung WHERE Ma = p_MaHinhThucTuyenDung) THEN
            RETURN QUERY SELECT ('ERROR|MaHinhThucTuyenDung|Mã hình thức tuyển dụng ' || p_MaHinhThucTuyenDung || ' không tồn tại trong DM_HinhThucTuyenDung')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    -- ===== SAFE DATE CONVERSION =====
    BEGIN
        v_ThoiGianTuyenDungDate := TO_DATE(p_ThoiGianTuyenDung, 'DD/MM/YYYY');
    EXCEPTION WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|ThoiGianTuyenDung|Định dạng thời gian tuyển dụng không hợp lệ: ''' || p_ThoiGianTuyenDung || '''. Yêu cầu: dd/MM/yyyy')::VARCHAR(1000), NULL::INT;
        RETURN;
    END;
    
    -- ===== INSERT =====
    INSERT INTO ViecLamSauTotNghiep (
        NguoiHocID, TenDonViCapBang, DonViTuyenDung, MaHinhThucTuyenDung,
        ThoiGianTuyenDung, MaViTriViecLam, MucLuongKhoiDiem
    ) VALUES (
        v_NguoiHocID, p_TenDonViCapBang, p_DonViTuyenDung, p_MaHinhThucTuyenDung,
        v_ThoiGianTuyenDungDate, p_MaViTriViecLam, p_MucLuongKhoiDiem
    )
    RETURNING ID INTO v_ViecLamID;
    
    RETURN QUERY SELECT 'INSERTED'::VARCHAR(1000), v_ViecLamID;
EXCEPTION
    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
