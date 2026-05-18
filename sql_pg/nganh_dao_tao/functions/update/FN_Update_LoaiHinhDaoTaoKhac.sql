-- =============================================
-- Function: FN_Update_LoaiHinhDaoTaoKhac
-- Mô tả: Cập nhật thông tin loại hình đào tạo khác theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_LoaiHinhDaoTaoKhac(
    p_ID INT,
    p_MaNganhDaoTao VARCHAR(20) DEFAULT NULL,
    p_MaLoaiHinhDaoTao INT DEFAULT NULL,
    p_SoQDChoPhep VARCHAR(100) DEFAULT NULL,
    p_NgayQDChoPhep VARCHAR(10) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayQDChoPhepDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM LoaiHinhDaoTaoKhac WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_NgayQDChoPhep IS NOT NULL AND p_NgayQDChoPhep != '' THEN
        v_NgayQDChoPhepDate := TO_DATE(p_NgayQDChoPhep, 'DD/MM/YYYY');
    END IF;

    -- Validate FK: MaNganhDaoTao
    IF p_MaNganhDaoTao IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_NganhDaoTao WHERE Ma = p_MaNganhDaoTao) THEN
            RETURN QUERY SELECT ('ERROR|MaNganhDaoTao|Mã ngành đào tạo ' || p_MaNganhDaoTao || ' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;

    -- Validate FK: MaLoaiHinhDaoTao
    IF p_MaLoaiHinhDaoTao IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_LoaiHinhDaoTao WHERE Ma = p_MaLoaiHinhDaoTao) THEN
            RETURN QUERY SELECT ('ERROR|MaLoaiHinhDaoTao|Mã loại hình đào tạo ' || p_MaLoaiHinhDaoTao || ' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;

    UPDATE LoaiHinhDaoTaoKhac SET
        MaNganhDaoTao = COALESCE(p_MaNganhDaoTao, MaNganhDaoTao),
        MaLoaiHinhDaoTao = COALESCE(p_MaLoaiHinhDaoTao, MaLoaiHinhDaoTao),
        SoQDChoPhep = COALESCE(p_SoQDChoPhep, SoQDChoPhep),
        NgayQDChoPhep = COALESCE(v_NgayQDChoPhepDate, NgayQDChoPhep),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN unique_violation THEN
        RETURN QUERY SELECT ('ERROR|unique|Vi phạm ràng buộc duy nhất: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
