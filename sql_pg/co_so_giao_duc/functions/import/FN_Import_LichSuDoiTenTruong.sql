-- =============================================
-- Function: FN_Import_LichSuDoiTenTruong
-- Mô tả: Import thông tin lịch sử đổi tên trường
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_LichSuDoiTenTruong(
    p_SoQuyetDinhDoiTen VARCHAR(100),
    p_NgayKyQuyetDinhDoiTen VARCHAR(10),
    p_TenTruongCu VARCHAR(500) DEFAULT NULL,
    p_TenTruongCuTiengAnh VARCHAR(500) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayKyQuyetDinhDoiTenDate DATE;
    v_RecordID INT;
    v_Result VARCHAR(20);
BEGIN
    -- ===== VALIDATE REQUIRED FIELDS =====
    IF p_SoQuyetDinhDoiTen IS NULL OR TRIM(p_SoQuyetDinhDoiTen) = '' THEN
        RETURN QUERY SELECT 'ERROR|SoQuyetDinhDoiTen|Số quyết định đổi tên không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_NgayKyQuyetDinhDoiTen IS NULL OR TRIM(p_NgayKyQuyetDinhDoiTen) = '' THEN
        RETURN QUERY SELECT 'ERROR|NgayKyQuyetDinhDoiTen|Ngày ký quyết định không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== DATE CONVERSIONS =====
    BEGIN
        v_NgayKyQuyetDinhDoiTenDate := TO_DATE(p_NgayKyQuyetDinhDoiTen, 'DD/MM/YYYY');
    EXCEPTION WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|NgayKyQuyetDinhDoiTen|Định dạng ngày ký quyết định không hợp lệ: ''' || p_NgayKyQuyetDinhDoiTen || '''')::VARCHAR(1000), NULL::INT;
        RETURN;
    END;
    
    -- ===== UPSERT LOGIC =====
    IF EXISTS (SELECT 1 FROM LichSuDoiTenTruong WHERE SoQuyetDinhDoiTen = p_SoQuyetDinhDoiTen) THEN
        UPDATE LichSuDoiTenTruong SET
            NgayKyQuyetDinhDoiTen = v_NgayKyQuyetDinhDoiTenDate,
            TenTruongCu = p_TenTruongCu,
            TenTruongCuTiengAnh = p_TenTruongCuTiengAnh,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE SoQuyetDinhDoiTen = p_SoQuyetDinhDoiTen;
        
        SELECT ID INTO v_RecordID FROM LichSuDoiTenTruong WHERE SoQuyetDinhDoiTen = p_SoQuyetDinhDoiTen;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO LichSuDoiTenTruong (
            TenTruongCu, TenTruongCuTiengAnh, SoQuyetDinhDoiTen, NgayKyQuyetDinhDoiTen
        ) VALUES (
            p_TenTruongCu, p_TenTruongCuTiengAnh, p_SoQuyetDinhDoiTen, v_NgayKyQuyetDinhDoiTenDate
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
