-- =============================================
-- Function: FN_Import_ThongTinKiemDinh_CSGD
-- Mô tả: Import thông tin kiểm định cơ sở giáo dục
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_ThongTinKiemDinh_CSGD(
    p_MaToChucKiemDinh VARCHAR(50),
    p_MaKetQuaKiemDinh VARCHAR(2),
    p_SoQuyetDinhKiemDinh VARCHAR(100) DEFAULT NULL,
    p_NgayCapChungNhanKiemDinh VARCHAR(10) DEFAULT NULL,
    p_ThoiHanKiemDinh VARCHAR(10) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayCapChungNhanKiemDinhDate DATE := NULL;
    v_ThoiHanKiemDinhDate DATE := NULL;
    v_RecordID INT;
    v_Result VARCHAR(20);
BEGIN
    -- ===== VALIDATE REQUIRED FIELDS =====
    IF p_MaToChucKiemDinh IS NULL OR TRIM(p_MaToChucKiemDinh) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaToChucKiemDinh|Mã tổ chức kiểm định không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaKetQuaKiemDinh IS NULL OR TRIM(p_MaKetQuaKiemDinh) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaKetQuaKiemDinh|Mã kết quả kiểm định không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FKs =====
    IF NOT EXISTS (SELECT 1 FROM DM_ToChucKiemDinh WHERE Ma = p_MaToChucKiemDinh) THEN
        RETURN QUERY SELECT ('ERROR|MaToChucKiemDinh|Mã tổ chức kiểm định ''' || p_MaToChucKiemDinh || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF NOT EXISTS (SELECT 1 FROM DM_KetQuaKiemDinh WHERE Ma = p_MaKetQuaKiemDinh) THEN
        RETURN QUERY SELECT ('ERROR|MaKetQuaKiemDinh|Mã kết quả kiểm định ''' || p_MaKetQuaKiemDinh || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== DATE CONVERSIONS =====
    IF p_NgayCapChungNhanKiemDinh IS NOT NULL AND TRIM(p_NgayCapChungNhanKiemDinh) != '' THEN
        BEGIN
            v_NgayCapChungNhanKiemDinhDate := TO_DATE(p_NgayCapChungNhanKiemDinh, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayCapChungNhanKiemDinh|Định dạng ngày cấp chứng nhận không hợp lệ: ''' || p_NgayCapChungNhanKiemDinh || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_ThoiHanKiemDinh IS NOT NULL AND TRIM(p_ThoiHanKiemDinh) != '' THEN
        BEGIN
            v_ThoiHanKiemDinhDate := TO_DATE(p_ThoiHanKiemDinh, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|ThoiHanKiemDinh|Định dạng thời hạn kiểm định không hợp lệ: ''' || p_ThoiHanKiemDinh || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    -- ===== UPSERT LOGIC =====
    IF EXISTS (SELECT 1 FROM ThongTinKiemDinh_CSGD 
               WHERE MaToChucKiemDinh = p_MaToChucKiemDinh 
               AND MaKetQuaKiemDinh = p_MaKetQuaKiemDinh) THEN
        UPDATE ThongTinKiemDinh_CSGD SET
            SoQuyetDinhKiemDinh = p_SoQuyetDinhKiemDinh,
            NgayCapChungNhanKiemDinh = v_NgayCapChungNhanKiemDinhDate,
            ThoiHanKiemDinh = v_ThoiHanKiemDinhDate,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaToChucKiemDinh = p_MaToChucKiemDinh 
        AND MaKetQuaKiemDinh = p_MaKetQuaKiemDinh;
        
        SELECT ID INTO v_RecordID FROM ThongTinKiemDinh_CSGD 
        WHERE MaToChucKiemDinh = p_MaToChucKiemDinh 
        AND MaKetQuaKiemDinh = p_MaKetQuaKiemDinh;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO ThongTinKiemDinh_CSGD (
            MaToChucKiemDinh, MaKetQuaKiemDinh, SoQuyetDinhKiemDinh,
            NgayCapChungNhanKiemDinh, ThoiHanKiemDinh
        ) VALUES (
            p_MaToChucKiemDinh, p_MaKetQuaKiemDinh, p_SoQuyetDinhKiemDinh,
            v_NgayCapChungNhanKiemDinhDate, v_ThoiHanKiemDinhDate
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
