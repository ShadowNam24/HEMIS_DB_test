-- =============================================
-- Function: FN_Update_HopDongThinhGiang
-- Mô tả: Cập nhật thông tin hợp đồng thỉnh giảng theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_HopDongThinhGiang(
    p_HopDongThinhGiangID INT,
    p_CanBoID INT DEFAULT NULL,
    p_MaHopDongThinhGiang VARCHAR(100) DEFAULT NULL,
    p_SoSoLaoDong VARCHAR(100) DEFAULT NULL,
    p_NgayCapSoLaoDong VARCHAR(10) DEFAULT NULL,
    p_NoiCapSoLaoDong VARCHAR(500) DEFAULT NULL,
    p_HieuLucTuNgay VARCHAR(10) DEFAULT NULL,
    p_HieuLucDenNgay VARCHAR(10) DEFAULT NULL,
    p_MaTinhTrangHopDong INT DEFAULT NULL,
    p_TyLeThoiGianGiangDay DECIMAL(5,2) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayCapSoLaoDongDate DATE := NULL;
    v_HieuLucTuNgayDate DATE := NULL;
    v_HieuLucDenNgayDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM HopDongThinhGiang WHERE ID = p_HopDongThinhGiangID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_NgayCapSoLaoDong IS NOT NULL AND p_NgayCapSoLaoDong != '' THEN
        BEGIN
            v_NgayCapSoLaoDongDate := TO_DATE(p_NgayCapSoLaoDong, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayCapSoLaoDong|Định dạng không hợp lệ: ''' || p_NgayCapSoLaoDong || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_HieuLucTuNgay IS NOT NULL AND p_HieuLucTuNgay != '' THEN
        BEGIN
            v_HieuLucTuNgayDate := TO_DATE(p_HieuLucTuNgay, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|HieuLucTuNgay|Định dạng không hợp lệ: ''' || p_HieuLucTuNgay || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_HieuLucDenNgay IS NOT NULL AND p_HieuLucDenNgay != '' THEN
        BEGIN
            v_HieuLucDenNgayDate := TO_DATE(p_HieuLucDenNgay, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|HieuLucDenNgay|Định dạng không hợp lệ: ''' || p_HieuLucDenNgay || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    UPDATE HopDongThinhGiang SET
        CanBoID = COALESCE(p_CanBoID, CanBoID),
        MaHopDongThinhGiang = COALESCE(p_MaHopDongThinhGiang, MaHopDongThinhGiang),
        SoSoLaoDong = COALESCE(p_SoSoLaoDong, SoSoLaoDong),
        NgayCapSoLaoDong = COALESCE(v_NgayCapSoLaoDongDate, NgayCapSoLaoDong),
        NoiCapSoLaoDong = COALESCE(p_NoiCapSoLaoDong, NoiCapSoLaoDong),
        HieuLucTuNgay = COALESCE(v_HieuLucTuNgayDate, HieuLucTuNgay),
        HieuLucDenNgay = COALESCE(v_HieuLucDenNgayDate, HieuLucDenNgay),
        MaTinhTrangHopDong = COALESCE(p_MaTinhTrangHopDong, MaTinhTrangHopDong),
        TyLeThoiGianGiangDay = COALESCE(p_TyLeThoiGianGiangDay, TyLeThoiGianGiangDay),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_HopDongThinhGiangID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_HopDongThinhGiangID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
