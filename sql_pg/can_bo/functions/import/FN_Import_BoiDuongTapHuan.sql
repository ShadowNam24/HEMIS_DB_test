-- =============================================
-- Function: FN_Import_BoiDuongTapHuan
-- Mô tả: Import bồi dưỡng tập huấn
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_BoiDuongTapHuan(
    p_HoVaTen VARCHAR(200),
    p_SoCCCD VARCHAR(20),
    p_TenKhoaBoiDuong VARCHAR(500),
    p_MaLoaiBoiDuong VARCHAR(10),
    p_DonViToChuc VARCHAR(500) DEFAULT NULL,
    p_DiaDiemToChuc VARCHAR(500) DEFAULT NULL,
    p_ThoiGianBatDau VARCHAR(10) DEFAULT NULL,
    p_ThoiGianKetThuc VARCHAR(10) DEFAULT NULL,
    p_MaNguonKinhPhi INT DEFAULT NULL,
    p_ChungChi VARCHAR(500) DEFAULT NULL,
    p_NgayCap VARCHAR(10) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_CanBoID INT;
    v_HoVaTenDB VARCHAR(200);
    v_ThoiGianBatDauDate DATE := NULL;
    v_ThoiGianKetThucDate DATE := NULL;
    v_NgayCapDate DATE := NULL;
    v_BoiDuongTapHuanID INT;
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
    
    IF p_ThoiGianBatDau IS NOT NULL AND TRIM(p_ThoiGianBatDau) != '' THEN
        BEGIN v_ThoiGianBatDauDate := TO_DATE(p_ThoiGianBatDau, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT 'ERROR|ThoiGianBatDau|Định dạng không hợp lệ'::VARCHAR(1000), NULL::INT; RETURN; END;
    END IF;
    
    IF p_ThoiGianKetThuc IS NOT NULL AND TRIM(p_ThoiGianKetThuc) != '' THEN
        BEGIN v_ThoiGianKetThucDate := TO_DATE(p_ThoiGianKetThuc, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT 'ERROR|ThoiGianKetThuc|Định dạng không hợp lệ'::VARCHAR(1000), NULL::INT; RETURN; END;
    END IF;
    
    IF p_NgayCap IS NOT NULL AND TRIM(p_NgayCap) != '' THEN
        BEGIN v_NgayCapDate := TO_DATE(p_NgayCap, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT 'ERROR|NgayCap|Định dạng không hợp lệ'::VARCHAR(1000), NULL::INT; RETURN; END;
    END IF;
    
    INSERT INTO BoiDuongTapHuan (CanBoID, TenKhoaBoiDuong, DonViToChuc, MaLoaiBoiDuong, DiaDiemToChuc, ThoiGianBatDau, ThoiGianKetThuc, MaNguonKinhPhi, ChungChi, NgayCap)
    VALUES (v_CanBoID, p_TenKhoaBoiDuong, p_DonViToChuc, p_MaLoaiBoiDuong, p_DiaDiemToChuc, v_ThoiGianBatDauDate, v_ThoiGianKetThucDate, p_MaNguonKinhPhi, p_ChungChi, v_NgayCapDate)
    RETURNING ID INTO v_BoiDuongTapHuanID;
    
    RETURN QUERY SELECT 'INSERTED'::VARCHAR(1000), v_BoiDuongTapHuanID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
