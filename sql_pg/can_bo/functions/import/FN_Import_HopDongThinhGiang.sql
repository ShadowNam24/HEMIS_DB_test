-- =============================================
-- Function: FN_Import_HopDongThinhGiang
-- Mô tả: Import hợp đồng thỉnh giảng
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_HopDongThinhGiang(
    p_HoVaTen VARCHAR(200),
    p_SoCCCD VARCHAR(20),
    p_MaHopDongThinhGiang VARCHAR(100),
    p_HieuLucTuNgay VARCHAR(10),
    p_MaTinhTrangHopDong INT,
    p_SoSoLaoDong VARCHAR(100) DEFAULT NULL,
    p_NgayCapSoLaoDong VARCHAR(10) DEFAULT NULL,
    p_NoiCapSoLaoDong VARCHAR(500) DEFAULT NULL,
    p_HieuLucDenNgay VARCHAR(10) DEFAULT NULL,
    p_TyLeThoiGianGiangDay DECIMAL(5,2) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_CanBoID INT;
    v_HoVaTenDB VARCHAR(200);
    v_HieuLucTuNgayDate DATE;
    v_HieuLucDenNgayDate DATE := NULL;
    v_NgayCapSoLaoDongDate DATE := NULL;
    v_ExportResult VARCHAR(20);
    v_HopDongThinhGiangID INT;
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
    
    BEGIN v_HieuLucTuNgayDate := TO_DATE(p_HieuLucTuNgay, 'DD/MM/YYYY');
    EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT 'ERROR|HieuLucTuNgay|Định dạng không hợp lệ'::VARCHAR(1000), NULL::INT; RETURN; END;
    
    IF p_HieuLucDenNgay IS NOT NULL AND TRIM(p_HieuLucDenNgay) != '' THEN
        BEGIN v_HieuLucDenNgayDate := TO_DATE(p_HieuLucDenNgay, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT 'ERROR|HieuLucDenNgay|Định dạng không hợp lệ'::VARCHAR(1000), NULL::INT; RETURN; END;
    END IF;
    
    IF p_NgayCapSoLaoDong IS NOT NULL AND TRIM(p_NgayCapSoLaoDong) != '' THEN
        BEGIN v_NgayCapSoLaoDongDate := TO_DATE(p_NgayCapSoLaoDong, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT 'ERROR|NgayCapSoLaoDong|Định dạng không hợp lệ'::VARCHAR(1000), NULL::INT; RETURN; END;
    END IF;
    
    IF EXISTS (SELECT 1 FROM HopDongThinhGiang WHERE CanBoID = v_CanBoID AND MaHopDongThinhGiang = p_MaHopDongThinhGiang) THEN
        UPDATE HopDongThinhGiang SET
            SoSoLaoDong = p_SoSoLaoDong, NgayCapSoLaoDong = v_NgayCapSoLaoDongDate,
            NoiCapSoLaoDong = p_NoiCapSoLaoDong, HieuLucTuNgay = v_HieuLucTuNgayDate,
            HieuLucDenNgay = v_HieuLucDenNgayDate, MaTinhTrangHopDong = p_MaTinhTrangHopDong,
            TyLeThoiGianGiangDay = p_TyLeThoiGianGiangDay, UpdatedAt = CURRENT_TIMESTAMP
        WHERE CanBoID = v_CanBoID AND MaHopDongThinhGiang = p_MaHopDongThinhGiang;
        
        SELECT ID INTO v_HopDongThinhGiangID FROM HopDongThinhGiang WHERE CanBoID = v_CanBoID AND MaHopDongThinhGiang = p_MaHopDongThinhGiang;
        v_ExportResult := 'UPDATED';
    ELSE
        INSERT INTO HopDongThinhGiang (CanBoID, MaHopDongThinhGiang, SoSoLaoDong, NgayCapSoLaoDong, NoiCapSoLaoDong, HieuLucTuNgay, HieuLucDenNgay, MaTinhTrangHopDong, TyLeThoiGianGiangDay)
        VALUES (v_CanBoID, p_MaHopDongThinhGiang, p_SoSoLaoDong, v_NgayCapSoLaoDongDate, p_NoiCapSoLaoDong, v_HieuLucTuNgayDate, v_HieuLucDenNgayDate, p_MaTinhTrangHopDong, p_TyLeThoiGianGiangDay)
        RETURNING ID INTO v_HopDongThinhGiangID;
        v_ExportResult := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_HopDongThinhGiangID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
