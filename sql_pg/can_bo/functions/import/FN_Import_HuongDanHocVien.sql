-- =============================================
-- Function: FN_Import_HuongDanHocVien
-- Mô tả: Import hướng dẫn SV/HV/NCS
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_HuongDanHocVien(
    p_HoVaTen VARCHAR(200),
    p_SoCCCD VARCHAR(20),
    p_CCCDNguoiHoc VARCHAR(20),
    p_TrachNhiemHuongDan VARCHAR(500),
    p_ThoiGianBatDau VARCHAR(10),
    p_ThoiGianKetThuc VARCHAR(10)
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_CanBoID INT;
    v_HoVaTenDB VARCHAR(200);
    v_ThoiGianBatDauDate DATE;
    v_ThoiGianKetThucDate DATE;
    v_HuongDanHocVienID INT;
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
    
    BEGIN v_ThoiGianKetThucDate := TO_DATE(p_ThoiGianKetThuc, 'DD/MM/YYYY');
    EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT 'ERROR|ThoiGianKetThuc|Định dạng không hợp lệ'::VARCHAR(1000), NULL::INT; RETURN; END;
    
    INSERT INTO HuongDanHocVien (CanBoID, CCCDNguoiHoc, TrachNhiemHuongDan, ThoiGianBatDau, ThoiGianKetThuc)
    VALUES (v_CanBoID, p_CCCDNguoiHoc, p_TrachNhiemHuongDan, v_ThoiGianBatDauDate, v_ThoiGianKetThucDate)
    RETURNING ID INTO v_HuongDanHocVienID;
    
    RETURN QUERY SELECT 'INSERTED'::VARCHAR(1000), v_HuongDanHocVienID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
