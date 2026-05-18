-- =============================================
-- Function: FN_Import_BanGiamHieu
-- Mô tả: Import thông tin thành viên Ban giám hiệu
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_BanGiamHieu(
    p_SoCCCD VARCHAR(20),
    p_MaChucVu INT,
    p_SoQuyetDinhThanhLap VARCHAR(100),
    p_NgayRaQuyetDinh VARCHAR(10),
    p_MaTrangThaiLamViec INT,
    p_NoiBanHanhQuyetDinh VARCHAR(200) DEFAULT NULL,
    p_ThoiHanChucVu VARCHAR(100) DEFAULT NULL,
    p_NgayChuyenTrangThai VARCHAR(10) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayRaQuyetDinhDate DATE := NULL;
    v_NgayChuyenTrangThaiDate DATE := NULL;
    v_RecordID INT;
    v_Result VARCHAR(20);
BEGIN
    -- ===== VALIDATE REQUIRED FIELDS =====
    IF p_SoCCCD IS NULL OR TRIM(p_SoCCCD) = '' THEN
        RETURN QUERY SELECT 'ERROR|SoCCCD|Số CCCD không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaChucVu IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaChucVu|Mã chức vụ không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_SoQuyetDinhThanhLap IS NULL OR TRIM(p_SoQuyetDinhThanhLap) = '' THEN
        RETURN QUERY SELECT 'ERROR|SoQuyetDinhThanhLap|Số quyết định thành lập không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_NgayRaQuyetDinh IS NULL OR TRIM(p_NgayRaQuyetDinh) = '' THEN
        RETURN QUERY SELECT 'ERROR|NgayRaQuyetDinh|Ngày ra quyết định không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaTrangThaiLamViec IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaTrangThaiLamViec|Mã trạng thái làm việc không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FKs (Codes) =====
    IF NOT EXISTS (SELECT 1 FROM DM_ChucVuCoQuanCongTac WHERE Ma = p_MaChucVu) THEN
        RETURN QUERY SELECT ('ERROR|MaChucVu|Mã chức vụ ' || p_MaChucVu || ' không tồn tại trong danh mục')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF NOT EXISTS (SELECT 1 FROM DM_TrangThaiLamViec WHERE Ma = p_MaTrangThaiLamViec) THEN
        RETURN QUERY SELECT ('ERROR|MaTrangThaiLamViec|Mã trạng thái làm việc ' || p_MaTrangThaiLamViec || ' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- Validate Cán bộ exists
    IF NOT EXISTS (SELECT 1 FROM CanBo WHERE SoCCCD = p_SoCCCD) THEN
        RETURN QUERY SELECT ('ERROR|SoCCCD|Cán bộ với số CCCD ''' || p_SoCCCD || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- ===== SAFE DATE CONVERSIONS =====
    BEGIN
        v_NgayRaQuyetDinhDate := TO_DATE(p_NgayRaQuyetDinh, 'DD/MM/YYYY');
    EXCEPTION WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|NgayRaQuyetDinh|Định dạng ngày không hợp lệ: ''' || p_NgayRaQuyetDinh || '''')::VARCHAR(1000), NULL::INT;
        RETURN;
    END;

    IF p_NgayChuyenTrangThai IS NOT NULL AND TRIM(p_NgayChuyenTrangThai) <> '' THEN
        BEGIN
            v_NgayChuyenTrangThaiDate := TO_DATE(p_NgayChuyenTrangThai, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayChuyenTrangThai|Định dạng ngày không hợp lệ: ''' || p_NgayChuyenTrangThai || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    -- ===== UPSERT LOGIC =====
    IF EXISTS (SELECT 1 FROM BanGiamHieu WHERE SoCCCD = p_SoCCCD AND MaChucVu = p_MaChucVu) THEN
        UPDATE BanGiamHieu SET
            SoQuyetDinhThanhLap = p_SoQuyetDinhThanhLap,
            NgayRaQuyetDinh = v_NgayRaQuyetDinhDate,
            NoiBanHanhQuyetDinh = p_NoiBanHanhQuyetDinh,
            ThoiHanChucVu = p_ThoiHanChucVu,
            MaTrangThaiLamViec = p_MaTrangThaiLamViec,
            NgayChuyenTrangThai = v_NgayChuyenTrangThaiDate,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE SoCCCD = p_SoCCCD AND MaChucVu = p_MaChucVu;
        
        SELECT ID INTO v_RecordID FROM BanGiamHieu WHERE SoCCCD = p_SoCCCD AND MaChucVu = p_MaChucVu;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO BanGiamHieu (
            SoCCCD, MaChucVu, SoQuyetDinhThanhLap, NgayRaQuyetDinh,
            NoiBanHanhQuyetDinh, ThoiHanChucVu, MaTrangThaiLamViec, NgayChuyenTrangThai
        ) VALUES (
            p_SoCCCD, p_MaChucVu, p_SoQuyetDinhThanhLap, v_NgayRaQuyetDinhDate,
            p_NoiBanHanhQuyetDinh, p_ThoiHanChucVu, p_MaTrangThaiLamViec, v_NgayChuyenTrangThaiDate
        )
        RETURNING ID INTO v_RecordID;
        v_Result := 'INSERTED';
    END IF;

    RETURN QUERY SELECT v_Result::VARCHAR(1000), v_RecordID;

EXCEPTION
    WHEN unique_violation THEN
        RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu')::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Lỗi khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
