-- =============================================
-- Function: FN_Import_CoCauToChuc
-- Mô tả: Import thông tin cơ cấu tổ chức
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_CoCauToChuc(
    p_MaPhongBan VARCHAR(50),
    p_TenPhongBan VARCHAR(500),
    p_MaLoaiPhongBan VARCHAR(50),
    p_MaPhongBanCha VARCHAR(50) DEFAULT NULL,
    p_SoQuyetDinhThanhLap VARCHAR(100) DEFAULT NULL,
    p_NgayRaQuyetDinh VARCHAR(10) DEFAULT NULL,
    p_MaTrangThaiHoatDong INT DEFAULT NULL,
    p_MaDinhDanhDienTu VARCHAR(100) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayRaQuyetDinhDate DATE := NULL;
    v_RecordID INT;
    v_Result VARCHAR(20);
BEGIN
    -- ===== VALIDATE REQUIRED FIELDS =====
    IF p_MaPhongBan IS NULL OR TRIM(p_MaPhongBan) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaPhongBan|Mã phòng ban không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_TenPhongBan IS NULL OR TRIM(p_TenPhongBan) = '' THEN
        RETURN QUERY SELECT 'ERROR|TenPhongBan|Tên phòng ban không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaLoaiPhongBan IS NULL OR TRIM(p_MaLoaiPhongBan) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaLoaiPhongBan|Mã loại phòng ban không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FKs =====
    IF p_MaLoaiPhongBan IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_LoaiPhongBan WHERE Ma = p_MaLoaiPhongBan) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiPhongBan|Mã loại phòng ban ''' || p_MaLoaiPhongBan || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaTrangThaiHoatDong IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_TrangThaiHoatDong WHERE Ma = p_MaTrangThaiHoatDong) THEN
        RETURN QUERY SELECT ('ERROR|MaTrangThaiHoatDong|Mã trạng thái hoạt động ' || p_MaTrangThaiHoatDong || ' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaPhongBanCha IS NOT NULL AND TRIM(p_MaPhongBanCha) != '' AND NOT EXISTS (SELECT 1 FROM CoCauToChuc WHERE MaPhongBan = p_MaPhongBanCha) THEN
        RETURN QUERY SELECT ('ERROR|MaPhongBanCha|Mã phòng ban cha ''' || p_MaPhongBanCha || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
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
    
    -- ===== UPSERT LOGIC =====
    IF EXISTS (SELECT 1 FROM CoCauToChuc WHERE MaPhongBan = p_MaPhongBan) THEN
        UPDATE CoCauToChuc SET
            TenPhongBan = p_TenPhongBan,
            MaLoaiPhongBan = p_MaLoaiPhongBan,
            MaPhongBanCha = CASE WHEN p_MaPhongBanCha IS NOT NULL AND TRIM(p_MaPhongBanCha) != '' THEN p_MaPhongBanCha ELSE NULL END,
            SoQuyetDinhThanhLap = p_SoQuyetDinhThanhLap,
            NgayRaQuyetDinh = v_NgayRaQuyetDinhDate,
            MaTrangThaiHoatDong = p_MaTrangThaiHoatDong,
            MaDinhDanhDienTu = p_MaDinhDanhDienTu,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaPhongBan = p_MaPhongBan;
        
        SELECT ID INTO v_RecordID FROM CoCauToChuc WHERE MaPhongBan = p_MaPhongBan;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO CoCauToChuc (
            MaPhongBan, TenPhongBan, MaLoaiPhongBan, MaPhongBanCha,
            SoQuyetDinhThanhLap, NgayRaQuyetDinh, MaTrangThaiHoatDong, MaDinhDanhDienTu
        ) VALUES (
            p_MaPhongBan, p_TenPhongBan, p_MaLoaiPhongBan, 
            CASE WHEN p_MaPhongBanCha IS NOT NULL AND TRIM(p_MaPhongBanCha) != '' THEN p_MaPhongBanCha ELSE NULL END,
            p_SoQuyetDinhThanhLap, v_NgayRaQuyetDinhDate, p_MaTrangThaiHoatDong, p_MaDinhDanhDienTu
        )
        RETURNING ID INTO v_RecordID;
        v_Result := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_Result::VARCHAR(1000), v_RecordID;
EXCEPTION
    WHEN unique_violation THEN
        RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu (Mã phòng ban đã tồn tại): ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
