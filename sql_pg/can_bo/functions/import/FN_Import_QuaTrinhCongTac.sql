-- =============================================
-- Function: FN_Import_QuaTrinhCongTac
-- Mô tả: Import quá trình công tác
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_QuaTrinhCongTac(
    p_HoVaTen VARCHAR(200),
    p_SoCCCD VARCHAR(20),
    p_TuThangNam VARCHAR(10),
    p_DenThangNam VARCHAR(10),
    p_MaChucVu VARCHAR(10),
    p_MaChucDanhGiangVien INT DEFAULT NULL,
    p_DonViCongTac VARCHAR(500) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_CanBoID INT;
    v_HoVaTenDB VARCHAR(200);
    v_TuThangNamDate DATE;
    v_DenThangNamDate DATE;
    v_QuaTrinhCongTacID INT;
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
    
    -- ===== SAFE DATE CONVERSIONS =====
    BEGIN v_TuThangNamDate := TO_DATE(p_TuThangNam, 'DD/MM/YYYY');
    EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT 'ERROR|TuThangNam|Định dạng không hợp lệ'::VARCHAR(1000), NULL::INT; RETURN; END;
    
    BEGIN v_DenThangNamDate := TO_DATE(p_DenThangNam, 'DD/MM/YYYY');
    EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT 'ERROR|DenThangNam|Định dạng không hợp lệ'::VARCHAR(1000), NULL::INT; RETURN; END;
    
    -- ===== INSERT (không UPSERT vì có thể nhiều record) =====
    INSERT INTO QuaTrinhCongTac (CanBoID, TuThangNam, DenThangNam, MaChucVu, MaChucDanhGiangVien, DonViCongTac)
    VALUES (v_CanBoID, v_TuThangNamDate, v_DenThangNamDate, p_MaChucVu, p_MaChucDanhGiangVien, p_DonViCongTac)
    RETURNING ID INTO v_QuaTrinhCongTacID;
    
    RETURN QUERY SELECT 'INSERTED'::VARCHAR(1000), v_QuaTrinhCongTacID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
