-- =============================================
-- Function: FN_Import_KyLuatCanBo
-- Mô tả: Import kỷ luật cán bộ
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_KyLuatCanBo(
    p_HoVaTen VARCHAR(200),
    p_SoCCCD VARCHAR(20),
    p_MaLoaiKyLuat INT,
    p_MaCapQuyetDinh INT,
    p_NgayQuyetDinh VARCHAR(10),
    p_SoQuyetDinh VARCHAR(100),
    p_NamBiKyLuat INT,
    p_LyDo VARCHAR(1000) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_CanBoID INT;
    v_HoVaTenDB VARCHAR(200);
    v_NgayQuyetDinhDate DATE;
    v_KyLuatCanBoID INT;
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
    
    BEGIN v_NgayQuyetDinhDate := TO_DATE(p_NgayQuyetDinh, 'DD/MM/YYYY');
    EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT 'ERROR|NgayQuyetDinh|Định dạng không hợp lệ'::VARCHAR(1000), NULL::INT; RETURN; END;
    
    INSERT INTO KyLuatCanBo (CanBoID, MaLoaiKyLuat, LyDo, MaCapQuyetDinh, NgayQuyetDinh, SoQuyetDinh, NamBiKyLuat)
    VALUES (v_CanBoID, p_MaLoaiKyLuat, p_LyDo, p_MaCapQuyetDinh, v_NgayQuyetDinhDate, p_SoQuyetDinh, p_NamBiKyLuat)
    RETURNING ID INTO v_KyLuatCanBoID;
    
    RETURN QUERY SELECT 'INSERTED'::VARCHAR(1000), v_KyLuatCanBoID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
