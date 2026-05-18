-- =============================================
-- Function: FN_Import_KhoaHoc
-- Mô tả: Import thông tin khóa học
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_KhoaHoc(
    p_TuNam INT,
    p_DenNam INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_RecordID INT;
    v_Result VARCHAR(20);
BEGIN
    -- ===== VALIDATE REQUIRED FIELDS =====
    IF p_TuNam IS NULL THEN
        RETURN QUERY SELECT 'ERROR|TuNam|Từ năm không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_DenNam IS NULL THEN
        RETURN QUERY SELECT 'ERROR|DenNam|Đến năm không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE BUSINESS RULES =====
    IF p_DenNam < p_TuNam THEN
        RETURN QUERY SELECT 'ERROR|DenNam|Đến năm phải lớn hơn hoặc bằng từ năm'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== UPSERT LOGIC =====
    IF EXISTS (SELECT 1 FROM KhoaHoc WHERE TuNam = p_TuNam AND DenNam = p_DenNam) THEN
        SELECT ID INTO v_RecordID FROM KhoaHoc WHERE TuNam = p_TuNam AND DenNam = p_DenNam;
        v_Result := 'UPDATED';
        -- Không cần update vì chỉ có TuNam và DenNam là unique key
    ELSE
        INSERT INTO KhoaHoc (TuNam, DenNam)
        VALUES (p_TuNam, p_DenNam)
        RETURNING ID INTO v_RecordID;
        v_Result := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_Result::VARCHAR(1000), v_RecordID;
EXCEPTION
    WHEN unique_violation THEN
        RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu (Khóa học đã tồn tại): ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
