-- =============================================
-- Function: FN_Import_ChiTieuTuyenSinh
-- Mô tả: Import chỉ tiêu tuyển sinh theo ngành
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_ChiTieuTuyenSinh(
    p_MaLoaiHinhDaoTao INT,
    p_MaNganhDaoTao VARCHAR(20),
    p_Nam INT,
    p_ChiTieu INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ID INT;
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaLoaiHinhDaoTao IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaLoaiHinhDaoTao|Mã loại hình đào tạo không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaNganhDaoTao IS NULL OR TRIM(p_MaNganhDaoTao) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaNganhDaoTao|Mã ngành đào tạo không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_Nam IS NULL THEN
        RETURN QUERY SELECT 'ERROR|Nam|Năm không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_ChiTieu IS NULL THEN
        RETURN QUERY SELECT 'ERROR|ChiTieu|Chỉ tiêu không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK =====
    IF NOT EXISTS (SELECT 1 FROM DM_LoaiHinhDaoTao WHERE Ma = p_MaLoaiHinhDaoTao) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiHinhDaoTao|Mã loại hình đào tạo ' || p_MaLoaiHinhDaoTao || ' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF NOT EXISTS (SELECT 1 FROM DM_NganhDaoTao WHERE Ma = p_MaNganhDaoTao) THEN
        RETURN QUERY SELECT ('ERROR|MaNganhDaoTao|Mã ngành đào tạo ''' || p_MaNganhDaoTao || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- ===== INSERT =====
    INSERT INTO ChiTieuTuyenSinh (MaLoaiHinhDaoTao, MaNganhDaoTao, Nam, ChiTieu)
    VALUES (p_MaLoaiHinhDaoTao, p_MaNganhDaoTao, p_Nam, p_ChiTieu)
    RETURNING ChiTieuTuyenSinh.ID INTO v_ID;

    RETURN QUERY SELECT 'INSERTED'::VARCHAR(1000), v_ID;
EXCEPTION
    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
