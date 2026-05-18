-- =============================================
-- Function: FN_Update_DonViCongTac
-- Mô tả: Cập nhật thông tin đơn vị công tác theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_DonViCongTac(
    p_DonViCongTacID INT,
    p_CanBoID INT DEFAULT NULL,
    p_MaPhongBan VARCHAR(50) DEFAULT NULL,
    p_MaChucVu VARCHAR(10) DEFAULT NULL,
    p_MaHinhThucBoNhiem INT DEFAULT NULL,
    p_SoQuyetDinh VARCHAR(100) DEFAULT NULL,
    p_NgayQuyetDinh VARCHAR(10) DEFAULT NULL,
    p_LaDonViChinh VARCHAR(10) DEFAULT NULL,        -- 'Có'/'Không'
    p_LaDonViGiangDay VARCHAR(10) DEFAULT NULL,     -- 'Có'/'Không'
    p_HieuLucTuNgay VARCHAR(10) DEFAULT NULL,
    p_HieuLucDenNgay VARCHAR(10) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayQuyetDinhDate DATE := NULL;
    v_HieuLucTuNgayDate DATE := NULL;
    v_HieuLucDenNgayDate DATE := NULL;
    v_LaDonViChinh BOOLEAN;
    v_LaDonViGiangDay BOOLEAN;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM DonViCongTac WHERE ID = p_DonViCongTacID) THEN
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

    IF p_LaDonViChinh IS NOT NULL THEN
        v_LaDonViChinh := (UPPER(TRIM(p_LaDonViChinh)) = 'CÓ');
    END IF;
    
    IF p_LaDonViGiangDay IS NOT NULL THEN
        v_LaDonViGiangDay := (UPPER(TRIM(p_LaDonViGiangDay)) = 'CÓ');
    END IF;

    UPDATE DonViCongTac SET
        CanBoID = COALESCE(p_CanBoID, CanBoID),
        MaPhongBan = COALESCE(p_MaPhongBan, MaPhongBan),
        MaChucVu = COALESCE(p_MaChucVu, MaChucVu),
        MaHinhThucBoNhiem = COALESCE(p_MaHinhThucBoNhiem, MaHinhThucBoNhiem),
        SoQuyetDinh = COALESCE(p_SoQuyetDinh, SoQuyetDinh),
        NgayQuyetDinh = COALESCE(v_NgayQuyetDinhDate, NgayQuyetDinh),
        LaDonViChinh = COALESCE(v_LaDonViChinh, LaDonViChinh),
        LaDonViGiangDay = COALESCE(v_LaDonViGiangDay, LaDonViGiangDay),
        HieuLucTuNgay = COALESCE(v_HieuLucTuNgayDate, HieuLucTuNgay),
        HieuLucDenNgay = COALESCE(v_HieuLucDenNgayDate, HieuLucDenNgay),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_DonViCongTacID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_DonViCongTacID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
