-- =============================================
-- Function: FN_Update_LinhVucNghienCuuCanBo
-- Mô tả: Cập nhật thông tin lĩnh vực nghiên cứu theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_LinhVucNghienCuuCanBo(
    p_LinhVucNghienCuuCanBoID INT,
    p_CanBoID INT DEFAULT NULL,
    p_MaLinhVucNghienCuu INT DEFAULT NULL,
    p_LaLinhVucChuyenSau VARCHAR(10) DEFAULT NULL,  -- 'Có'/'Không'
    p_SoNamNghienCuu INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_LaLinhVucChuyenSau BOOLEAN;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM LinhVucNghienCuuCanBo WHERE ID = p_LinhVucNghienCuuCanBoID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_LaLinhVucChuyenSau IS NOT NULL THEN
        v_LaLinhVucChuyenSau := (UPPER(TRIM(p_LaLinhVucChuyenSau)) = 'CÓ');
    END IF;

    UPDATE LinhVucNghienCuuCanBo SET
        CanBoID = COALESCE(p_CanBoID, CanBoID),
        MaLinhVucNghienCuu = COALESCE(p_MaLinhVucNghienCuu, MaLinhVucNghienCuu),
        LaLinhVucChuyenSau = COALESCE(v_LaLinhVucChuyenSau, LaLinhVucChuyenSau),
        SoNamNghienCuu = COALESCE(p_SoNamNghienCuu, SoNamNghienCuu),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_LinhVucNghienCuuCanBoID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_LinhVucNghienCuuCanBoID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
