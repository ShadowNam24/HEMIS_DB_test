-- =============================================
-- Function: FN_Import_PhongXuongThucHanh
-- Mô tả: Import thông tin phòng/xưởng thực hành
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_PhongXuongThucHanh(
    p_MaCongTrinhCSVC VARCHAR(50),
    p_MaLinhVucDaoTao INT DEFAULT NULL,
    p_MucDoDapUngNhuCauNCKH VARCHAR(255) DEFAULT NULL,
    p_NamDuaVaoSuDung INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_PXTHID INT;
    v_ExportResult VARCHAR(20);
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaCongTrinhCSVC IS NULL OR TRIM(p_MaCongTrinhCSVC) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaCongTrinhCSVC|Mã công trình tham chiếu không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- ===== VALIDATE FK =====
    IF NOT EXISTS (SELECT 1 FROM CongTrinhCoSoVatChat WHERE MaCongTrinh = p_MaCongTrinhCSVC) THEN
        RETURN QUERY SELECT ('ERROR|MaCongTrinhCSVC|Mã công trình CSVC ''' || p_MaCongTrinhCSVC || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_MaLinhVucDaoTao IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_LinhVucDaoTao WHERE Ma = p_MaLinhVucDaoTao) THEN
        RETURN QUERY SELECT ('ERROR|MaLinhVucDaoTao|Mã lĩnh vực đào tạo ''' || p_MaLinhVucDaoTao || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;

    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM PhongXuongThucHanh WHERE MaCongTrinhCSVC = p_MaCongTrinhCSVC) THEN
        UPDATE PhongXuongThucHanh SET
            MaLinhVucDaoTao = COALESCE(p_MaLinhVucDaoTao, MaLinhVucDaoTao),
            MucDoDapUngNhuCauNCKH = COALESCE(p_MucDoDapUngNhuCauNCKH, MucDoDapUngNhuCauNCKH),
            NamDuaVaoSuDung = COALESCE(p_NamDuaVaoSuDung, NamDuaVaoSuDung),
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaCongTrinhCSVC = p_MaCongTrinhCSVC;
        
        SELECT ID INTO v_PXTHID FROM PhongXuongThucHanh WHERE MaCongTrinhCSVC = p_MaCongTrinhCSVC;
        v_ExportResult := 'UPDATED';
    ELSE
        INSERT INTO PhongXuongThucHanh (
            MaCongTrinhCSVC, MaLinhVucDaoTao,
            MucDoDapUngNhuCauNCKH, NamDuaVaoSuDung
        ) VALUES (
            p_MaCongTrinhCSVC, p_MaLinhVucDaoTao,
            p_MucDoDapUngNhuCauNCKH, p_NamDuaVaoSuDung
        )
        RETURNING ID INTO v_PXTHID;
        v_ExportResult := 'INSERTED';
    END IF;

    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_PXTHID;
EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
