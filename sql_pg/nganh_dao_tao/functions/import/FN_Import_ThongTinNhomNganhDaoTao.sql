-- =============================================
-- Function: FN_Import_ThongTinNhomNganhDaoTao
-- Mô tả: Import thông tin nhóm ngành đào tạo
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_ThongTinNhomNganhDaoTao(
    p_MaLinhVucDaoTao INT,
    p_MaNhomNganh VARCHAR(10),
    p_MaNganhDaoTao VARCHAR(20)
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ExportResult VARCHAR(20);
    v_ThongTinNhomNganhID INT;
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaLinhVucDaoTao IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaLinhVucDaoTao|Mã lĩnh vực đào tạo không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaNhomNganh IS NULL OR TRIM(p_MaNhomNganh) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaNhomNganh|Mã nhóm ngành không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaNganhDaoTao IS NULL OR TRIM(p_MaNganhDaoTao) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaNganhDaoTao|Mã ngành đào tạo không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: LinhVucDaoTao =====
    IF NOT EXISTS (SELECT 1 FROM DM_LinhVucDaoTao WHERE Ma = p_MaLinhVucDaoTao) THEN
        RETURN QUERY SELECT ('ERROR|MaLinhVucDaoTao|Mã lĩnh vực đào tạo ''' || p_MaLinhVucDaoTao || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: NhomNganh =====
    IF NOT EXISTS (SELECT 1 FROM DM_NhomNganh WHERE Ma = p_MaNhomNganh) THEN
        RETURN QUERY SELECT ('ERROR|MaNhomNganh|Mã nhóm ngành ''' || p_MaNhomNganh || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: NganhDaoTao =====
    IF NOT EXISTS (SELECT 1 FROM DM_NganhDaoTao WHERE Ma = p_MaNganhDaoTao) THEN
        RETURN QUERY SELECT ('ERROR|MaNganhDaoTao|Mã ngành đào tạo ''' || p_MaNganhDaoTao || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM ThongTinNhomNganhDaoTao WHERE MaLinhVucDaoTao = p_MaLinhVucDaoTao AND MaNhomNganh = p_MaNhomNganh AND MaNganhDaoTao = p_MaNganhDaoTao) THEN
        SELECT ID INTO v_ThongTinNhomNganhID FROM ThongTinNhomNganhDaoTao WHERE MaLinhVucDaoTao = p_MaLinhVucDaoTao AND MaNhomNganh = p_MaNhomNganh AND MaNganhDaoTao = p_MaNganhDaoTao;
        v_ExportResult := 'EXISTS';
    ELSE
        INSERT INTO ThongTinNhomNganhDaoTao (MaLinhVucDaoTao, MaNhomNganh, MaNganhDaoTao)
        VALUES (p_MaLinhVucDaoTao, p_MaNhomNganh, p_MaNganhDaoTao)
        RETURNING ID INTO v_ThongTinNhomNganhID;
        v_ExportResult := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_ThongTinNhomNganhID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
