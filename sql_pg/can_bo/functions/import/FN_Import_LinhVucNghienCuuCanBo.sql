-- =============================================
-- Function: FN_Import_LinhVucNghienCuuCanBo
-- Mô tả: Import thông tin lĩnh vực nghiên cứu
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_LinhVucNghienCuuCanBo(
    p_HoVaTen VARCHAR(200),
    p_SoCCCD VARCHAR(20),
    p_MaLinhVucNghienCuu INT,
    p_LaLinhVucChuyenSau VARCHAR(10) DEFAULT NULL,   -- 'Có'/'Không'
    p_SoNamNghienCuu INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_CanBoID INT;
    v_HoVaTenDB VARCHAR(200);
    v_LaLinhVucChuyenSau BOOLEAN := FALSE;
    v_ExportResult VARCHAR(20);
    v_LinhVucNghienCuuCanBoID INT;
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_SoCCCD IS NULL OR TRIM(p_SoCCCD) = '' THEN
        RETURN QUERY SELECT 'ERROR|SoCCCD|Số CCCD không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: CanBo =====
    SELECT ID, Ho || ' ' || Ten INTO v_CanBoID, v_HoVaTenDB FROM CanBo WHERE SoCCCD = p_SoCCCD;
    IF v_CanBoID IS NULL THEN
        RETURN QUERY SELECT ('ERROR|SoCCCD|Không tìm thấy cán bộ với CCCD: ''' || p_SoCCCD || '''')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE: Đối chiếu họ tên =====
    IF p_HoVaTen IS NOT NULL AND v_HoVaTenDB != p_HoVaTen THEN
        RETURN QUERY SELECT 'ERROR|HoVaTen|Họ tên không khớp!'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK =====
    IF p_MaLinhVucNghienCuu IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_LinhVucNghienCuu WHERE Ma = p_MaLinhVucNghienCuu) THEN
        RETURN QUERY SELECT 'ERROR|MaLinhVucNghienCuu|Mã lĩnh vực nghiên cứu không tồn tại'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== BOOLEAN CONVERSION =====
    v_LaLinhVucChuyenSau := (UPPER(TRIM(COALESCE(p_LaLinhVucChuyenSau, ''))) = 'CÓ');
    
    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM LinhVucNghienCuuCanBo WHERE CanBoID = v_CanBoID AND MaLinhVucNghienCuu = p_MaLinhVucNghienCuu) THEN
        UPDATE LinhVucNghienCuuCanBo SET
            LaLinhVucChuyenSau = v_LaLinhVucChuyenSau,
            SoNamNghienCuu = p_SoNamNghienCuu,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE CanBoID = v_CanBoID AND MaLinhVucNghienCuu = p_MaLinhVucNghienCuu;
        
        SELECT ID INTO v_LinhVucNghienCuuCanBoID FROM LinhVucNghienCuuCanBo WHERE CanBoID = v_CanBoID AND MaLinhVucNghienCuu = p_MaLinhVucNghienCuu;
        v_ExportResult := 'UPDATED';
    ELSE
        INSERT INTO LinhVucNghienCuuCanBo (CanBoID, MaLinhVucNghienCuu, LaLinhVucChuyenSau, SoNamNghienCuu)
        VALUES (v_CanBoID, p_MaLinhVucNghienCuu, v_LaLinhVucChuyenSau, p_SoNamNghienCuu)
        RETURNING ID INTO v_LinhVucNghienCuuCanBoID;
        v_ExportResult := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_LinhVucNghienCuuCanBoID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
