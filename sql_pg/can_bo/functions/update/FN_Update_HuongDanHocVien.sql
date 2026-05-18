-- =============================================
-- Function: FN_Update_HuongDanHocVien
-- Mô tả: Cập nhật thông tin hướng dẫn học viên theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_HuongDanHocVien(
    p_HuongDanHocVienID INT,
    p_CanBoID INT DEFAULT NULL,
    p_CCCDNguoiHoc VARCHAR(20) DEFAULT NULL,
    p_TrachNhiemHuongDan VARCHAR(500) DEFAULT NULL,
    p_ThoiGianBatDau VARCHAR(10) DEFAULT NULL,
    p_ThoiGianKetThuc VARCHAR(10) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ThoiGianBatDauDate DATE := NULL;
    v_ThoiGianKetThucDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM HuongDanHocVien WHERE ID = p_HuongDanHocVienID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_ThoiGianBatDau IS NOT NULL AND p_ThoiGianBatDau != '' THEN
        BEGIN
            v_ThoiGianBatDauDate := TO_DATE(p_ThoiGianBatDau, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|ThoiGianBatDau|Định dạng không hợp lệ: ''' || p_ThoiGianBatDau || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_ThoiGianKetThuc IS NOT NULL AND p_ThoiGianKetThuc != '' THEN
        BEGIN
            v_ThoiGianKetThucDate := TO_DATE(p_ThoiGianKetThuc, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|ThoiGianKetThuc|Định dạng không hợp lệ: ''' || p_ThoiGianKetThuc || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    UPDATE HuongDanHocVien SET
        CanBoID = COALESCE(p_CanBoID, CanBoID),
        CCCDNguoiHoc = COALESCE(p_CCCDNguoiHoc, CCCDNguoiHoc),
        TrachNhiemHuongDan = COALESCE(p_TrachNhiemHuongDan, TrachNhiemHuongDan),
        ThoiGianBatDau = COALESCE(v_ThoiGianBatDauDate, ThoiGianBatDau),
        ThoiGianKetThuc = COALESCE(v_ThoiGianKetThucDate, ThoiGianKetThuc),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_HuongDanHocVienID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_HuongDanHocVienID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
