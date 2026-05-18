-- =============================================
-- Function: FN_Import_KyLuat
-- Mô tả: Import thông tin kỷ luật
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_KyLuat(
    p_SoCCCD VARCHAR(20),
    p_MaLoaiKyLuat INT,
    p_LyDo VARCHAR(1000) DEFAULT NULL,
    p_MaCapQuyetDinh INT DEFAULT NULL,
    p_SoQuyetDinh VARCHAR(100) DEFAULT NULL,
    p_NgayQuyetDinh VARCHAR(10) DEFAULT NULL,
    p_NamBiKyLuat INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NguoiHocID INT;
    v_NgayQuyetDinhDate DATE := NULL;
    v_KyLuatID INT;
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_SoCCCD IS NULL OR TRIM(p_SoCCCD) = '' THEN
        RETURN QUERY SELECT 'ERROR|SoCCCD|Số CCCD không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaLoaiKyLuat IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaLoaiKyLuat|Mã loại kỷ luật không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: NguoiHoc =====
    SELECT ID INTO v_NguoiHocID FROM NguoiHoc WHERE SoCCCD = p_SoCCCD;
    IF v_NguoiHocID IS NULL THEN
        RETURN QUERY SELECT ('ERROR|SoCCCD|Không tìm thấy người học với CCCD: ''' || p_SoCCCD || '''')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: MaLoaiKyLuat =====
    IF NOT EXISTS (SELECT 1 FROM DM_LoaiKyLuat WHERE Ma = p_MaLoaiKyLuat) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiKyLuat|Mã loại kỷ luật ' || p_MaLoaiKyLuat || ' không tồn tại trong DM_LoaiKyLuat')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: MaCapQuyetDinh (optional, dùng DM_CapKhenThuong) =====
    IF p_MaCapQuyetDinh IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_CapKhenThuong WHERE Ma = p_MaCapQuyetDinh) THEN
            RETURN QUERY SELECT ('ERROR|MaCapQuyetDinh|Mã cấp quyết định ' || p_MaCapQuyetDinh || ' không tồn tại trong DM_CapKhenThuong')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    -- ===== SAFE DATE CONVERSION =====
    IF p_NgayQuyetDinh IS NOT NULL AND TRIM(p_NgayQuyetDinh) != '' THEN
        BEGIN
            v_NgayQuyetDinhDate := TO_DATE(p_NgayQuyetDinh, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayQuyetDinh|Định dạng ngày quyết định không hợp lệ: ''' || p_NgayQuyetDinh || '''. Yêu cầu: dd/MM/yyyy')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    -- ===== INSERT =====
    INSERT INTO KyLuat (
        NguoiHocID, MaLoaiKyLuat, LyDo, MaCapQuyetDinh,
        SoQuyetDinh, NgayQuyetDinh, NamBiKyLuat
    ) VALUES (
        v_NguoiHocID, p_MaLoaiKyLuat, p_LyDo, p_MaCapQuyetDinh,
        p_SoQuyetDinh, v_NgayQuyetDinhDate, p_NamBiKyLuat
    )
    RETURNING ID INTO v_KyLuatID;
    
    RETURN QUERY SELECT 'INSERTED'::VARCHAR(1000), v_KyLuatID;
EXCEPTION
    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
