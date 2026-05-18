-- =============================================
-- Function: FN_Import_DonViCongTac
-- Mô tả: Import thông tin đơn vị công tác
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_DonViCongTac(
    p_HoVaTen VARCHAR(200),
    p_SoCCCD VARCHAR(20),
    p_MaPhongBan VARCHAR(50),
    p_MaChucVu VARCHAR(10),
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
    v_CanBoID INT;
    v_HoVaTenDB VARCHAR(200);
    v_NgayQuyetDinhDate DATE := NULL;
    v_HieuLucTuNgayDate DATE := NULL;
    v_HieuLucDenNgayDate DATE := NULL;
    v_LaDonViChinh BOOLEAN := FALSE;
    v_LaDonViGiangDay BOOLEAN := FALSE;
    v_ExportResult VARCHAR(20);
    v_DonViCongTacID INT;
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_SoCCCD IS NULL OR TRIM(p_SoCCCD) = '' THEN
        RETURN QUERY SELECT 'ERROR|SoCCCD|Số CCCD không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaPhongBan IS NULL OR TRIM(p_MaPhongBan) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaPhongBan|Mã phòng ban không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: CanBo =====
    SELECT ID, Ho || ' ' || Ten INTO v_CanBoID, v_HoVaTenDB FROM CanBo WHERE SoCCCD = p_SoCCCD;
    IF v_CanBoID IS NULL THEN
        RETURN QUERY SELECT ('ERROR|SoCCCD|Không tìm thấy cán bộ với CCCD: ''' || p_SoCCCD || '''')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE: Đối chiếu họ tên =====
    IF p_HoVaTen IS NOT NULL AND v_HoVaTenDB != p_HoVaTen THEN
        RETURN QUERY SELECT ('ERROR|HoVaTen|Họ tên không khớp! CCCD ' || p_SoCCCD || ' có họ tên "' || v_HoVaTenDB || '" trong hệ thống')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: ChucVu =====
    IF p_MaChucVu IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_ChucVu WHERE Ma = p_MaChucVu) THEN
        RETURN QUERY SELECT ('ERROR|MaChucVu|Mã chức vụ ''' || p_MaChucVu || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== SAFE DATE CONVERSIONS =====
    IF p_NgayQuyetDinh IS NOT NULL AND TRIM(p_NgayQuyetDinh) != '' THEN
        BEGIN v_NgayQuyetDinhDate := TO_DATE(p_NgayQuyetDinh, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT 'ERROR|NgayQuyetDinh|Định dạng không hợp lệ'::VARCHAR(1000), NULL::INT; RETURN; END;
    END IF;
    
    IF p_HieuLucTuNgay IS NOT NULL AND TRIM(p_HieuLucTuNgay) != '' THEN
        BEGIN v_HieuLucTuNgayDate := TO_DATE(p_HieuLucTuNgay, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT 'ERROR|HieuLucTuNgay|Định dạng không hợp lệ'::VARCHAR(1000), NULL::INT; RETURN; END;
    END IF;
    
    IF p_HieuLucDenNgay IS NOT NULL AND TRIM(p_HieuLucDenNgay) != '' THEN
        BEGIN v_HieuLucDenNgayDate := TO_DATE(p_HieuLucDenNgay, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT 'ERROR|HieuLucDenNgay|Định dạng không hợp lệ'::VARCHAR(1000), NULL::INT; RETURN; END;
    END IF;
    
    -- ===== BOOLEAN CONVERSIONS =====
    v_LaDonViChinh := (UPPER(TRIM(COALESCE(p_LaDonViChinh, ''))) = 'CÓ');
    v_LaDonViGiangDay := (UPPER(TRIM(COALESCE(p_LaDonViGiangDay, ''))) = 'CÓ');
    
    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM DonViCongTac WHERE CanBoID = v_CanBoID AND MaPhongBan = p_MaPhongBan) THEN
        UPDATE DonViCongTac SET
            MaChucVu = p_MaChucVu, MaHinhThucBoNhiem = p_MaHinhThucBoNhiem,
            SoQuyetDinh = p_SoQuyetDinh, NgayQuyetDinh = v_NgayQuyetDinhDate,
            LaDonViChinh = v_LaDonViChinh, LaDonViGiangDay = v_LaDonViGiangDay,
            HieuLucTuNgay = v_HieuLucTuNgayDate, HieuLucDenNgay = v_HieuLucDenNgayDate,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE CanBoID = v_CanBoID AND MaPhongBan = p_MaPhongBan;
        
        SELECT ID INTO v_DonViCongTacID FROM DonViCongTac WHERE CanBoID = v_CanBoID AND MaPhongBan = p_MaPhongBan;
        v_ExportResult := 'UPDATED';
    ELSE
        INSERT INTO DonViCongTac (CanBoID, MaPhongBan, MaChucVu, MaHinhThucBoNhiem, SoQuyetDinh, NgayQuyetDinh,
            LaDonViChinh, LaDonViGiangDay, HieuLucTuNgay, HieuLucDenNgay)
        VALUES (v_CanBoID, p_MaPhongBan, p_MaChucVu, p_MaHinhThucBoNhiem, p_SoQuyetDinh, v_NgayQuyetDinhDate,
            v_LaDonViChinh, v_LaDonViGiangDay, v_HieuLucTuNgayDate, v_HieuLucDenNgayDate)
        RETURNING ID INTO v_DonViCongTacID;
        v_ExportResult := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_DonViCongTacID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
