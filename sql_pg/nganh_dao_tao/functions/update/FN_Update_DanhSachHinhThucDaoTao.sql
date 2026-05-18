-- =============================================
-- Function: FN_Update_DanhSachHinhThucDaoTao
-- Mô tả: Cập nhật thông tin hình thức đào tạo theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_DanhSachHinhThucDaoTao(
    p_ID INT,
    p_MaNganhDaoTao VARCHAR(20) DEFAULT NULL,
    p_MaHinhThucDaoTaoTheoHTTS INT DEFAULT NULL,
    p_KeHoachDaoTaoChuan DECIMAL(5,2) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM DanhSachHinhThucDaoTao WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- Validate FK: MaNganhDaoTao
    IF p_MaNganhDaoTao IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_NganhDaoTao WHERE Ma = p_MaNganhDaoTao) THEN
            RETURN QUERY SELECT ('ERROR|MaNganhDaoTao|Mã ngành đào tạo ' || p_MaNganhDaoTao || ' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;

    -- Validate FK: MaHinhThucDaoTaoTheoHTTS
    IF p_MaHinhThucDaoTaoTheoHTTS IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_HinhThucDaoTaoTheoHTTS WHERE Ma = p_MaHinhThucDaoTaoTheoHTTS) THEN
            RETURN QUERY SELECT ('ERROR|MaHinhThucDaoTaoTheoHTTS|Mã hình thức đào tạo ' || p_MaHinhThucDaoTaoTheoHTTS || ' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;

    UPDATE DanhSachHinhThucDaoTao SET
        MaNganhDaoTao = COALESCE(p_MaNganhDaoTao, MaNganhDaoTao),
        MaHinhThucDaoTaoTheoHTTS = COALESCE(p_MaHinhThucDaoTaoTheoHTTS, MaHinhThucDaoTaoTheoHTTS),
        KeHoachDaoTaoChuan = COALESCE(p_KeHoachDaoTaoChuan, KeHoachDaoTaoChuan),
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
