-- =============================================
-- Function: FN_Import_HoiDongTruong
-- Mô tả: Import thông tin thành viên Hội đồng trường
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_HoiDongTruong(
    p_SoCCCD VARCHAR(20),
    p_MaChucDanhHoiDong INT,
    p_SoQuyetDinh VARCHAR(100),
    p_NgayRaQuyetDinh VARCHAR(10),
    p_DonViKyQuyetDinh VARCHAR(200),
    p_MaTrangThaiLamViec INT,
    p_ThoiHanChucDanh VARCHAR(100) DEFAULT NULL,
    p_NgayChuyenTrangThai VARCHAR(10) DEFAULT NULL,
    p_FileMinhChung TEXT DEFAULT NULL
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
    
    IF p_MaChucDanhHoiDong IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaChucDanhHoiDong|Mã chức danh hội đồng không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaTrangThaiLamViec IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaTrangThaiLamViec|Mã trạng thái làm việc không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FKs (Codes) =====
    IF NOT EXISTS (SELECT 1 FROM DM_ChucDanhHoiDong WHERE Ma = p_MaChucDanhHoiDong) THEN
        RETURN QUERY SELECT ('ERROR|MaChucDanhHoiDong|Mã chức danh ' || p_MaChucDanhHoiDong || ' không tồn tại trong danh mục')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF NOT EXISTS (SELECT 1 FROM DM_TrangThaiLamViec WHERE Ma = p_MaTrangThaiLamViec) THEN
        RETURN QUERY SELECT ('ERROR|MaTrangThaiLamViec|Mã trạng thái ' || p_MaTrangThaiLamViec || ' không tồn tại trong danh mục')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- Validate Can Bo (FK)
    IF NOT EXISTS (SELECT 1 FROM CanBo WHERE SoCCCD = p_SoCCCD) THEN
        RETURN QUERY SELECT ('ERROR|SoCCCD|Cán bộ với số CCCD ''' || p_SoCCCD || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- ===== DATE CONVERSIONS =====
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
    
    -- ===== UPSERT LOGIC (Match by SoCCCD) =====
    IF EXISTS (SELECT 1 FROM HoiDongTruong WHERE SoCCCD = p_SoCCCD) THEN
        UPDATE HoiDongTruong SET
            MaChucDanhHoiDong = p_MaChucDanhHoiDong,
            SoQuyetDinh = p_SoQuyetDinh,
            NgayRaQuyetDinh = v_NgayRaQuyetDinhDate,
            DonViKyQuyetDinh = p_DonViKyQuyetDinh,
            ThoiHanChucDanh = p_ThoiHanChucDanh,
            MaTrangThaiLamViec = p_MaTrangThaiLamViec,
            NgayChuyenTrangThai = v_NgayChuyenTrangThaiDate,
            FileMinhChung = p_FileMinhChung,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE SoCCCD = p_SoCCCD;
        
        SELECT ID INTO v_RecordID FROM HoiDongTruong WHERE SoCCCD = p_SoCCCD;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO HoiDongTruong (
            SoCCCD, MaChucDanhHoiDong, SoQuyetDinh, NgayRaQuyetDinh, DonViKyQuyetDinh,
            ThoiHanChucDanh, MaTrangThaiLamViec, NgayChuyenTrangThai, FileMinhChung
        ) VALUES (
            p_SoCCCD, p_MaChucDanhHoiDong, p_SoQuyetDinh, v_NgayRaQuyetDinhDate, p_DonViKyQuyetDinh,
            p_ThoiHanChucDanh, p_MaTrangThaiLamViec, v_NgayChuyenTrangThaiDate, p_FileMinhChung
        )
        RETURNING ID INTO v_RecordID;
        v_Result := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_Result::VARCHAR(1000), v_RecordID;
EXCEPTION
    WHEN unique_violation THEN
        RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
