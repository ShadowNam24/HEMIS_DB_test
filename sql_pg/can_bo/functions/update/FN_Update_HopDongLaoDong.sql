-- =============================================
-- Function: FN_Update_HopDongLaoDong
-- Mô tả: Cập nhật thông tin hợp đồng lao động theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_HopDongLaoDong(
    p_HopDongLaoDongID INT,
    p_CanBoID INT DEFAULT NULL,
    p_SoHopDong VARCHAR(100) DEFAULT NULL,
    p_MaLoaiHopDong VARCHAR(10) DEFAULT NULL,
    p_SoQuyetDinh VARCHAR(100) DEFAULT NULL,
    p_NgayQuyetDinh VARCHAR(10) DEFAULT NULL,
    p_HieuLucTuNgay VARCHAR(10) DEFAULT NULL,
    p_HieuLucDenNgay VARCHAR(10) DEFAULT NULL,
    p_MaTinhTrangHopDong INT DEFAULT NULL,
    p_LamViecToanThoiGian VARCHAR(10) DEFAULT NULL  -- 'Có'/'Không'
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayQuyetDinhDate DATE := NULL;
    v_HieuLucTuNgayDate DATE := NULL;
    v_HieuLucDenNgayDate DATE := NULL;
    v_LamViecToanThoiGian BOOLEAN;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM HopDongLaoDong WHERE ID = p_HopDongLaoDongID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_NgayQuyetDinh IS NOT NULL AND p_NgayQuyetDinh != '' THEN
        BEGIN
            v_NgayQuyetDinhDate := TO_DATE(p_NgayQuyetDinh, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayQuyetDinh|Định dạng không hợp lệ: ''' || p_NgayQuyetDinh || '''')::VARCHAR(1000), NULL::INT;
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

    IF p_LamViecToanThoiGian IS NOT NULL THEN
        v_LamViecToanThoiGian := (UPPER(TRIM(p_LamViecToanThoiGian)) = 'CÓ');
    END IF;

    UPDATE HopDongLaoDong SET
        CanBoID = COALESCE(p_CanBoID, CanBoID),
        SoHopDong = COALESCE(p_SoHopDong, SoHopDong),
        MaLoaiHopDong = COALESCE(p_MaLoaiHopDong, MaLoaiHopDong),
        SoQuyetDinh = COALESCE(p_SoQuyetDinh, SoQuyetDinh),
        NgayQuyetDinh = COALESCE(v_NgayQuyetDinhDate, NgayQuyetDinh),
        HieuLucTuNgay = COALESCE(v_HieuLucTuNgayDate, HieuLucTuNgay),
        HieuLucDenNgay = COALESCE(v_HieuLucDenNgayDate, HieuLucDenNgay),
        MaTinhTrangHopDong = COALESCE(p_MaTinhTrangHopDong, MaTinhTrangHopDong),
        LamViecToanThoiGian = COALESCE(v_LamViecToanThoiGian, LamViecToanThoiGian),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_HopDongLaoDongID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_HopDongLaoDongID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
