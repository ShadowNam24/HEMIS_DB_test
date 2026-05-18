-- =============================================
-- Function: FN_Import_HopDongLaoDong
-- Mô tả: Import hợp đồng lao động
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_HopDongLaoDong(
    p_HoVaTen VARCHAR(200),
    p_SoCCCD VARCHAR(20),
    p_SoHopDong VARCHAR(100),
    p_MaLoaiHopDong VARCHAR(10),
    p_SoQuyetDinh VARCHAR(100),
    p_NgayQuyetDinh VARCHAR(10),
    p_HieuLucTuNgay VARCHAR(10),
    p_MaTinhTrangHopDong INT,
    p_HieuLucDenNgay VARCHAR(10) DEFAULT NULL,
    p_LamViecToanThoiGian VARCHAR(10) DEFAULT NULL   -- 'Có'/'Không'
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_CanBoID INT;
    v_HoVaTenDB VARCHAR(200);
    v_NgayQuyetDinhDate DATE;
    v_HieuLucTuNgayDate DATE;
    v_HieuLucDenNgayDate DATE := NULL;
    v_LamViecToanThoiGian BOOLEAN := TRUE;
    v_ExportResult VARCHAR(20);
    v_HopDongLaoDongID INT;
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
    
    BEGIN v_HieuLucTuNgayDate := TO_DATE(p_HieuLucTuNgay, 'DD/MM/YYYY');
    EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT 'ERROR|HieuLucTuNgay|Định dạng không hợp lệ'::VARCHAR(1000), NULL::INT; RETURN; END;
    
    IF p_HieuLucDenNgay IS NOT NULL AND TRIM(p_HieuLucDenNgay) != '' THEN
        BEGIN v_HieuLucDenNgayDate := TO_DATE(p_HieuLucDenNgay, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT 'ERROR|HieuLucDenNgay|Định dạng không hợp lệ'::VARCHAR(1000), NULL::INT; RETURN; END;
    END IF;
    
    v_LamViecToanThoiGian := (UPPER(TRIM(COALESCE(p_LamViecToanThoiGian, 'CÓ'))) = 'CÓ');
    
    IF EXISTS (SELECT 1 FROM HopDongLaoDong WHERE CanBoID = v_CanBoID AND SoHopDong = p_SoHopDong) THEN
        UPDATE HopDongLaoDong SET
            MaLoaiHopDong = p_MaLoaiHopDong, SoQuyetDinh = p_SoQuyetDinh,
            NgayQuyetDinh = v_NgayQuyetDinhDate, HieuLucTuNgay = v_HieuLucTuNgayDate,
            HieuLucDenNgay = v_HieuLucDenNgayDate, MaTinhTrangHopDong = p_MaTinhTrangHopDong,
            LamViecToanThoiGian = v_LamViecToanThoiGian, UpdatedAt = CURRENT_TIMESTAMP
        WHERE CanBoID = v_CanBoID AND SoHopDong = p_SoHopDong;
        
        SELECT ID INTO v_HopDongLaoDongID FROM HopDongLaoDong WHERE CanBoID = v_CanBoID AND SoHopDong = p_SoHopDong;
        v_ExportResult := 'UPDATED';
    ELSE
        INSERT INTO HopDongLaoDong (CanBoID, SoHopDong, MaLoaiHopDong, SoQuyetDinh, NgayQuyetDinh, HieuLucTuNgay, HieuLucDenNgay, MaTinhTrangHopDong, LamViecToanThoiGian)
        VALUES (v_CanBoID, p_SoHopDong, p_MaLoaiHopDong, p_SoQuyetDinh, v_NgayQuyetDinhDate, v_HieuLucTuNgayDate, v_HieuLucDenNgayDate, p_MaTinhTrangHopDong, v_LamViecToanThoiGian)
        RETURNING ID INTO v_HopDongLaoDongID;
        v_ExportResult := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_HopDongLaoDongID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
