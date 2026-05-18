-- =============================================
-- Function: FN_Import_DanhSachHinhThucDaoTao
-- Mô tả: Import thông tin hình thức đào tạo của ngành
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_DanhSachHinhThucDaoTao(
    p_MaNganhDaoTao VARCHAR(20),
    p_MaHinhThucDaoTaoTheoHTTS INT,
    p_KeHoachDaoTaoChuan DECIMAL(5,2)
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ExportResult VARCHAR(20);
    v_DanhSachHinhThucID INT;
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaNganhDaoTao IS NULL OR TRIM(p_MaNganhDaoTao) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaNganhDaoTao|Mã ngành đào tạo không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaHinhThucDaoTaoTheoHTTS IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaHinhThucDaoTaoTheoHTTS|Mã hình thức đào tạo theo HTTS không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: NganhDaoTao =====
    IF NOT EXISTS (SELECT 1 FROM DM_NganhDaoTao WHERE Ma = p_MaNganhDaoTao) THEN
        RETURN QUERY SELECT ('ERROR|MaNganhDaoTao|Mã ngành đào tạo ''' || p_MaNganhDaoTao || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: HinhThucDaoTaoTheoHTTS =====
    IF NOT EXISTS (SELECT 1 FROM DM_HinhThucDaoTaoTheoHTTS WHERE Ma = p_MaHinhThucDaoTaoTheoHTTS) THEN
        RETURN QUERY SELECT ('ERROR|MaHinhThucDaoTaoTheoHTTS|Mã hình thức đào tạo theo HTTS ''' || p_MaHinhThucDaoTaoTheoHTTS || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM DanhSachHinhThucDaoTao WHERE MaNganhDaoTao = p_MaNganhDaoTao AND MaHinhThucDaoTaoTheoHTTS = p_MaHinhThucDaoTaoTheoHTTS) THEN
        UPDATE DanhSachHinhThucDaoTao SET
            KeHoachDaoTaoChuan = p_KeHoachDaoTaoChuan,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaNganhDaoTao = p_MaNganhDaoTao AND MaHinhThucDaoTaoTheoHTTS = p_MaHinhThucDaoTaoTheoHTTS;
        
        SELECT ID INTO v_DanhSachHinhThucID FROM DanhSachHinhThucDaoTao WHERE MaNganhDaoTao = p_MaNganhDaoTao AND MaHinhThucDaoTaoTheoHTTS = p_MaHinhThucDaoTaoTheoHTTS;
        v_ExportResult := 'UPDATED';
    ELSE
        INSERT INTO DanhSachHinhThucDaoTao (MaNganhDaoTao, MaHinhThucDaoTaoTheoHTTS, KeHoachDaoTaoChuan)
        VALUES (p_MaNganhDaoTao, p_MaHinhThucDaoTaoTheoHTTS, p_KeHoachDaoTaoChuan)
        RETURNING ID INTO v_DanhSachHinhThucID;
        v_ExportResult := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_DanhSachHinhThucID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
