-- =============================================
-- Function: FN_Import_ViPham
-- Mô tả: Import thông tin vi phạm
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_ViPham(
    p_SoCCCD VARCHAR(20),
    p_ThoiGianViPham VARCHAR(10),
    p_MaLoaiViPham VARCHAR(2),
    p_NoiDungViPham VARCHAR(1000) DEFAULT NULL,
    p_HinhThucXuLy VARCHAR(500) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NguoiHocID INT;
    v_ThoiGianViPhamDate DATE;
    v_ViPhamID INT;
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_SoCCCD IS NULL OR TRIM(p_SoCCCD) = '' THEN
        RETURN QUERY SELECT 'ERROR|SoCCCD|Số CCCD không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_ThoiGianViPham IS NULL OR TRIM(p_ThoiGianViPham) = '' THEN
        RETURN QUERY SELECT 'ERROR|ThoiGianViPham|Thời gian vi phạm không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaLoaiViPham IS NULL OR TRIM(p_MaLoaiViPham) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaLoaiViPham|Mã loại vi phạm không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: NguoiHoc =====
    SELECT ID INTO v_NguoiHocID FROM NguoiHoc WHERE SoCCCD = p_SoCCCD;
    IF v_NguoiHocID IS NULL THEN
        RETURN QUERY SELECT ('ERROR|SoCCCD|Không tìm thấy người học với CCCD: ''' || p_SoCCCD || '''')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: MaLoaiViPham =====
    IF NOT EXISTS (SELECT 1 FROM DM_LoaiViPham WHERE Ma = p_MaLoaiViPham) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiViPham|Mã loại vi phạm ''' || p_MaLoaiViPham || ''' không tồn tại trong DM_LoaiViPham')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== SAFE DATE CONVERSION =====
    BEGIN
        v_ThoiGianViPhamDate := TO_DATE(p_ThoiGianViPham, 'DD/MM/YYYY');
    EXCEPTION WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|ThoiGianViPham|Định dạng thời gian vi phạm không hợp lệ: ''' || p_ThoiGianViPham || '''. Yêu cầu: dd/MM/yyyy')::VARCHAR(1000), NULL::INT;
        RETURN;
    END;
    
    -- ===== INSERT =====
    INSERT INTO ViPham (NguoiHocID, ThoiGianViPham, NoiDungViPham, HinhThucXuLy, MaLoaiViPham)
    VALUES (v_NguoiHocID, v_ThoiGianViPhamDate, p_NoiDungViPham, p_HinhThucXuLy, p_MaLoaiViPham)
    RETURNING ID INTO v_ViPhamID;
    
    RETURN QUERY SELECT 'INSERTED'::VARCHAR(1000), v_ViPhamID;
EXCEPTION
    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
