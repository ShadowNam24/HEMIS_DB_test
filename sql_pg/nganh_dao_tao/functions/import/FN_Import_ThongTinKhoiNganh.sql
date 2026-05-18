-- =============================================
-- Function: FN_Import_ThongTinKhoiNganh
-- Mô tả: Import thông tin khối ngành
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_ThongTinKhoiNganh(
    p_MaKhoiNganh VARCHAR(10)
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ExportResult VARCHAR(20);
    v_ThongTinKhoiNganhID INT;
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaKhoiNganh IS NULL OR TRIM(p_MaKhoiNganh) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaKhoiNganh|Mã khối ngành không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: KhoiNganh =====
    IF NOT EXISTS (SELECT 1 FROM DM_KhoiNganh WHERE Ma = p_MaKhoiNganh) THEN
        RETURN QUERY SELECT ('ERROR|MaKhoiNganh|Mã khối ngành ''' || p_MaKhoiNganh || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM ThongTinKhoiNganh WHERE MaKhoiNganh = p_MaKhoiNganh) THEN
        SELECT ID INTO v_ThongTinKhoiNganhID FROM ThongTinKhoiNganh WHERE MaKhoiNganh = p_MaKhoiNganh;
        v_ExportResult := 'EXISTS';
    ELSE
        INSERT INTO ThongTinKhoiNganh (MaKhoiNganh)
        VALUES (p_MaKhoiNganh)
        RETURNING ID INTO v_ThongTinKhoiNganhID;
        v_ExportResult := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_ThongTinKhoiNganhID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
