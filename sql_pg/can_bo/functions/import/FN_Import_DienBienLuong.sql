-- =============================================
-- Function: FN_Import_DienBienLuong
-- Mô tả: Import diễn biến lương
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_DienBienLuong(
    p_HoVaTen VARCHAR(200),
    p_SoCCCD VARCHAR(20),
    p_MaTrinhDoDaoTao INT,
    p_NgayThangNam VARCHAR(10) DEFAULT NULL,
    p_MaBacLuong INT DEFAULT NULL,
    p_MaHeSoLuong INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_CanBoID INT;
    v_HoVaTenDB VARCHAR(200);
    v_NgayThangNamDate DATE := NULL;
    v_DienBienLuongID INT;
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
    
    IF p_NgayThangNam IS NOT NULL AND TRIM(p_NgayThangNam) != '' THEN
        BEGIN v_NgayThangNamDate := TO_DATE(p_NgayThangNam, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT 'ERROR|NgayThangNam|Định dạng không hợp lệ'::VARCHAR(1000), NULL::INT; RETURN; END;
    END IF;
    
    INSERT INTO DienBienLuong (CanBoID, MaTrinhDoDaoTao, NgayThangNam, MaBacLuong, MaHeSoLuong)
    VALUES (v_CanBoID, p_MaTrinhDoDaoTao, v_NgayThangNamDate, p_MaBacLuong, p_MaHeSoLuong)
    RETURNING ID INTO v_DienBienLuongID;
    
    RETURN QUERY SELECT 'INSERTED'::VARCHAR(1000), v_DienBienLuongID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
