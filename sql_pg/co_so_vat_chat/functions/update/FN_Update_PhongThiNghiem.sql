-- =============================================
-- Function: FN_Update_PhongThiNghiem
-- Mô tả: Cập nhật thông tin phòng thí nghiệm theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_PhongThiNghiem(
    p_ID INT,
    p_MaCongTrinhCSVC VARCHAR(50) DEFAULT NULL,
    p_MaLoaiPhongThiNghiem INT DEFAULT NULL,
    p_MaLinhVucDaoTao INT DEFAULT NULL,
    p_MucDoDapUngNhuCauNCKH VARCHAR(255) DEFAULT NULL,
    p_NamDuaVaoSuDung INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    -- Check existence
    IF NOT EXISTS (SELECT 1 FROM PhongThiNghiem WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- Validate FK
    IF p_MaCongTrinhCSVC IS NOT NULL AND NOT EXISTS (SELECT 1 FROM CongTrinhCoSoVatChat WHERE MaCongTrinh = p_MaCongTrinhCSVC) THEN
        RETURN QUERY SELECT ('ERROR|MaCongTrinhCSVC|Mã công trình CSVC ''' || p_MaCongTrinhCSVC || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaLoaiPhongThiNghiem IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_LoaiPhongThiNghiem WHERE Ma = p_MaLoaiPhongThiNghiem) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiPhongThiNghiem|Mã loại phòng thí nghiệm ''' || p_MaLoaiPhongThiNghiem || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaLinhVucDaoTao IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_LinhVucDaoTao WHERE Ma = p_MaLinhVucDaoTao) THEN
        RETURN QUERY SELECT ('ERROR|MaLinhVucDaoTao|Mã lĩnh vực đào tạo ''' || p_MaLinhVucDaoTao || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;

    UPDATE PhongThiNghiem SET
        MaCongTrinhCSVC = COALESCE(p_MaCongTrinhCSVC, MaCongTrinhCSVC),
        MaLoaiPhongThiNghiem = COALESCE(p_MaLoaiPhongThiNghiem, MaLoaiPhongThiNghiem),
        MaLinhVucDaoTao = COALESCE(p_MaLinhVucDaoTao, MaLinhVucDaoTao),
        MucDoDapUngNhuCauNCKH = COALESCE(p_MucDoDapUngNhuCauNCKH, MucDoDapUngNhuCauNCKH),
        NamDuaVaoSuDung = COALESCE(p_NamDuaVaoSuDung, NamDuaVaoSuDung),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
