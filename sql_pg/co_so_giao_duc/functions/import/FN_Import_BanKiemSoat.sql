-- =============================================
-- Function: FN_Import_BanKiemSoat
-- Mô tả: Import thông tin thành viên Ban kiểm soát
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_BanKiemSoat(
    p_SoCCCD VARCHAR(20),
    p_MaChucDanhHoiDong INT,
    p_SoQuyetDinh VARCHAR(100),
    p_NgayRaQuyetDinh VARCHAR(10),
    p_MaTrangThaiLamViec INT,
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

    -- ===== VALIDATE FKs (Codes) =====
    IF NOT EXISTS (SELECT 1 FROM DM_ChucDanhHoiDong WHERE Ma = p_MaChucDanhHoiDong) THEN
        RETURN QUERY SELECT ('ERROR|MaChucDanhHoiDong|Mã chức danh hội đồng ' || p_MaChucDanhHoiDong || ' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF NOT EXISTS (SELECT 1 FROM DM_TrangThaiLamViec WHERE Ma = p_MaTrangThaiLamViec) THEN
        RETURN QUERY SELECT ('ERROR|MaTrangThaiLamViec|Mã trạng thái làm việc ' || p_MaTrangThaiLamViec || ' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF NOT EXISTS (SELECT 1 FROM CanBo WHERE SoCCCD = p_SoCCCD) THEN
        RETURN QUERY SELECT ('ERROR|SoCCCD|Cán bộ với số CCCD ''' || p_SoCCCD || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- ===== SAFE DATE CONVERSIONS =====
    IF p_NgayRaQuyetDinh IS NOT NULL AND TRIM(p_NgayRaQuyetDinh) != '' THEN
        BEGIN
            v_NgayRaQuyetDinhDate := TO_DATE(p_NgayRaQuyetDinh, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayRaQuyetDinh|Định dạng ngày ra quyết định không hợp lệ: ''' || p_NgayRaQuyetDinh || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    IF p_NgayChuyenTrangThai IS NOT NULL AND TRIM(p_NgayChuyenTrangThai) != '' THEN
        BEGIN
            v_NgayChuyenTrangThaiDate := TO_DATE(p_NgayChuyenTrangThai, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayChuyenTrangThai|Định dạng ngày chuyển trạng thái không hợp lệ: ''' || p_NgayChuyenTrangThai || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    -- ===== UPSERT LOGIC =====
    IF EXISTS (SELECT 1 FROM BanKiemSoat WHERE SoCCCD = p_SoCCCD) THEN
        UPDATE BanKiemSoat SET
            MaChucDanhHoiDong = p_MaChucDanhHoiDong,
            SoQuyetDinh = p_SoQuyetDinh,
            NgayRaQuyetDinh = v_NgayRaQuyetDinhDate,
            MaTrangThaiLamViec = p_MaTrangThaiLamViec,
            NgayChuyenTrangThai = v_NgayChuyenTrangThaiDate,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE SoCCCD = p_SoCCCD;
        
        SELECT ID INTO v_RecordID FROM BanKiemSoat WHERE SoCCCD = p_SoCCCD;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO BanKiemSoat (
            SoCCCD, MaChucDanhHoiDong, SoQuyetDinh, NgayRaQuyetDinh,
            MaTrangThaiLamViec, NgayChuyenTrangThai
        ) VALUES (
            p_SoCCCD, p_MaChucDanhHoiDong, p_SoQuyetDinh, v_NgayRaQuyetDinhDate,
            p_MaTrangThaiLamViec, v_NgayChuyenTrangThaiDate
        )
        RETURNING ID INTO v_RecordID;
        v_Result := 'INSERTED';
    END IF;

    RETURN QUERY SELECT v_Result::VARCHAR(1000), v_RecordID;
EXCEPTION
    WHEN unique_violation THEN
        RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
