-- =============================================
-- Function: FN_Import_LoaiHinhDaoTaoKhac
-- Mô tả: Import thông tin loại hình đào tạo khác
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_LoaiHinhDaoTaoKhac(
    p_MaNganhDaoTao VARCHAR(20),
    p_MaLoaiHinhDaoTao INT,
    p_SoQDChoPhep VARCHAR(100) DEFAULT NULL,
    p_NgayQDChoPhep VARCHAR(10) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayQDChoPhepDate DATE := NULL;
    v_ExportResult VARCHAR(20);
    v_LoaiHinhDTKID INT;
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaNganhDaoTao IS NULL OR TRIM(p_MaNganhDaoTao) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaNganhDaoTao|Mã ngành đào tạo không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaLoaiHinhDaoTao IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaLoaiHinhDaoTao|Mã loại hình đào tạo không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: NganhDaoTao =====
    IF NOT EXISTS (SELECT 1 FROM DM_NganhDaoTao WHERE Ma = p_MaNganhDaoTao) THEN
        RETURN QUERY SELECT ('ERROR|MaNganhDaoTao|Mã ngành đào tạo ''' || p_MaNganhDaoTao || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: LoaiHinhDaoTao =====
    IF NOT EXISTS (SELECT 1 FROM DM_LoaiHinhDaoTao WHERE Ma = p_MaLoaiHinhDaoTao) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiHinhDaoTao|Mã loại hình đào tạo ''' || p_MaLoaiHinhDaoTao || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== SAFE DATE CONVERSIONS =====
    IF p_NgayQDChoPhep IS NOT NULL AND TRIM(p_NgayQDChoPhep) != '' THEN
        BEGIN v_NgayQDChoPhepDate := TO_DATE(p_NgayQDChoPhep, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT 'ERROR|NgayQDChoPhep|Định dạng không hợp lệ'::VARCHAR(1000), NULL::INT; RETURN; END;
    END IF;
    
    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM LoaiHinhDaoTaoKhac WHERE MaNganhDaoTao = p_MaNganhDaoTao AND MaLoaiHinhDaoTao = p_MaLoaiHinhDaoTao) THEN
        UPDATE LoaiHinhDaoTaoKhac SET
            SoQDChoPhep = p_SoQDChoPhep,
            NgayQDChoPhep = v_NgayQDChoPhepDate,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaNganhDaoTao = p_MaNganhDaoTao AND MaLoaiHinhDaoTao = p_MaLoaiHinhDaoTao;
        
        SELECT ID INTO v_LoaiHinhDTKID FROM LoaiHinhDaoTaoKhac WHERE MaNganhDaoTao = p_MaNganhDaoTao AND MaLoaiHinhDaoTao = p_MaLoaiHinhDaoTao;
        v_ExportResult := 'UPDATED';
    ELSE
        INSERT INTO LoaiHinhDaoTaoKhac (MaNganhDaoTao, MaLoaiHinhDaoTao, SoQDChoPhep, NgayQDChoPhep)
        VALUES (p_MaNganhDaoTao, p_MaLoaiHinhDaoTao, p_SoQDChoPhep, v_NgayQDChoPhepDate)
        RETURNING ID INTO v_LoaiHinhDTKID;
        v_ExportResult := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_LoaiHinhDTKID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
