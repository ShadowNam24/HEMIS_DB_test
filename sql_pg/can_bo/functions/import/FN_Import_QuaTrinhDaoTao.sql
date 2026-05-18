-- =============================================
-- Function: FN_Import_QuaTrinhDaoTao
-- Mô tả: Import quá trình đào tạo
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_QuaTrinhDaoTao(
    p_HoVaTen VARCHAR(200),
    p_SoCCCD VARCHAR(20),
    p_MaTrinhDoDaoTao INT,
    p_CoSoDaoTao VARCHAR(500),
    p_ThoiGianBatDau VARCHAR(10),
    p_MaQuocGiaDaoTao VARCHAR(10) DEFAULT NULL,
    p_ThoiGianKetThuc VARCHAR(10) DEFAULT NULL,
    p_MaNganhDaoTao VARCHAR(20) DEFAULT NULL,
    p_NamTotNghiep INT DEFAULT NULL,
    p_MaLoaiHinhDaoTao INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_CanBoID INT;
    v_HoVaTenDB VARCHAR(200);
    v_ThoiGianBatDauDate DATE;
    v_ThoiGianKetThucDate DATE := NULL;
    v_QuaTrinhDaoTaoID INT;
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
    
    BEGIN v_ThoiGianBatDauDate := TO_DATE(p_ThoiGianBatDau, 'DD/MM/YYYY');
    EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT 'ERROR|ThoiGianBatDau|Định dạng không hợp lệ'::VARCHAR(1000), NULL::INT; RETURN; END;
    
    IF p_ThoiGianKetThuc IS NOT NULL AND TRIM(p_ThoiGianKetThuc) != '' THEN
        BEGIN v_ThoiGianKetThucDate := TO_DATE(p_ThoiGianKetThuc, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT 'ERROR|ThoiGianKetThuc|Định dạng không hợp lệ'::VARCHAR(1000), NULL::INT; RETURN; END;
    END IF;
    
    INSERT INTO QuaTrinhDaoTao (CanBoID, MaTrinhDoDaoTao, MaQuocGiaDaoTao, CoSoDaoTao, ThoiGianBatDau, ThoiGianKetThuc, MaNganhDaoTao, NamTotNghiep, MaLoaiHinhDaoTao)
    VALUES (v_CanBoID, p_MaTrinhDoDaoTao, p_MaQuocGiaDaoTao, p_CoSoDaoTao, v_ThoiGianBatDauDate, v_ThoiGianKetThucDate, p_MaNganhDaoTao, p_NamTotNghiep, p_MaLoaiHinhDaoTao)
    RETURNING ID INTO v_QuaTrinhDaoTaoID;
    
    RETURN QUERY SELECT 'INSERTED'::VARCHAR(1000), v_QuaTrinhDaoTaoID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
