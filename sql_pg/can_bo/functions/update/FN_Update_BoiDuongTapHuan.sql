-- =============================================
-- Function: FN_Update_BoiDuongTapHuan
-- Mô tả: Cập nhật thông tin bồi dưỡng tập huấn theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_BoiDuongTapHuan(
    p_BoiDuongTapHuanID INT,
    p_CanBoID INT DEFAULT NULL,
    p_TenKhoaBoiDuong VARCHAR(500) DEFAULT NULL,
    p_DonViToChuc VARCHAR(500) DEFAULT NULL,
    p_MaLoaiBoiDuong VARCHAR(10) DEFAULT NULL,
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
    v_ThoiGianBatDauDate DATE := NULL;
    v_ThoiGianKetThucDate DATE := NULL;
    v_NgayCapDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM BoiDuongTapHuan WHERE ID = p_BoiDuongTapHuanID) THEN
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
    
    IF p_NgayCap IS NOT NULL AND p_NgayCap != '' THEN
        BEGIN
            v_NgayCapDate := TO_DATE(p_NgayCap, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayCap|Định dạng không hợp lệ: ''' || p_NgayCap || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    UPDATE BoiDuongTapHuan SET
        CanBoID = COALESCE(p_CanBoID, CanBoID),
        TenKhoaBoiDuong = COALESCE(p_TenKhoaBoiDuong, TenKhoaBoiDuong),
        DonViToChuc = COALESCE(p_DonViToChuc, DonViToChuc),
        MaLoaiBoiDuong = COALESCE(p_MaLoaiBoiDuong, MaLoaiBoiDuong),
        DiaDiemToChuc = COALESCE(p_DiaDiemToChuc, DiaDiemToChuc),
        ThoiGianBatDau = COALESCE(v_ThoiGianBatDauDate, ThoiGianBatDau),
        ThoiGianKetThuc = COALESCE(v_ThoiGianKetThucDate, ThoiGianKetThuc),
        MaNguonKinhPhi = COALESCE(p_MaNguonKinhPhi, MaNguonKinhPhi),
        ChungChi = COALESCE(p_ChungChi, ChungChi),
        NgayCap = COALESCE(v_NgayCapDate, NgayCap),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_BoiDuongTapHuanID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_BoiDuongTapHuanID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
