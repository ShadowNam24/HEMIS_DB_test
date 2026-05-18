-- =============================================
-- Function: FN_Import_ThongTinLinhVucDaoTao
-- Mô tả: Import thông tin lĩnh vực đào tạo
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_ThongTinLinhVucDaoTao(
    p_MaKhoiNganh VARCHAR(10),
    p_MaLinhVucDaoTao INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ExportResult VARCHAR(20);
    v_ThongTinLinhVucID INT;
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaKhoiNganh IS NULL OR TRIM(p_MaKhoiNganh) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaKhoiNganh|Mã khối ngành không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaLinhVucDaoTao IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaLinhVucDaoTao|Mã lĩnh vực đào tạo không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: KhoiNganh =====
    IF NOT EXISTS (SELECT 1 FROM DM_KhoiNganh WHERE Ma = p_MaKhoiNganh) THEN
        RETURN QUERY SELECT ('ERROR|MaKhoiNganh|Mã khối ngành ''' || p_MaKhoiNganh || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: LinhVucDaoTao =====
    IF NOT EXISTS (SELECT 1 FROM DM_LinhVucDaoTao WHERE Ma = p_MaLinhVucDaoTao) THEN
        RETURN QUERY SELECT ('ERROR|MaLinhVucDaoTao|Mã lĩnh vực đào tạo ''' || p_MaLinhVucDaoTao || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM ThongTinLinhVucDaoTao WHERE MaKhoiNganh = p_MaKhoiNganh AND MaLinhVucDaoTao = p_MaLinhVucDaoTao) THEN
        SELECT ID INTO v_ThongTinLinhVucID FROM ThongTinLinhVucDaoTao WHERE MaKhoiNganh = p_MaKhoiNganh AND MaLinhVucDaoTao = p_MaLinhVucDaoTao;
        v_ExportResult := 'EXISTS';
    ELSE
        INSERT INTO ThongTinLinhVucDaoTao (MaKhoiNganh, MaLinhVucDaoTao)
        VALUES (p_MaKhoiNganh, p_MaLinhVucDaoTao)
        RETURNING ID INTO v_ThongTinLinhVucID;
        v_ExportResult := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_ThongTinLinhVucID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
