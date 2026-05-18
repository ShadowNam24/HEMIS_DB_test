-- =============================================
-- Function: FN_Update_KyTucXa
-- Mô tả: Cập nhật thông tin kí túc xá theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_KyTucXa(
    p_ID INT,
    p_MaKyTucXa VARCHAR(50) DEFAULT NULL,
    p_MaHinhThucSoHuu INT DEFAULT NULL,
    p_TongSoChoO INT DEFAULT NULL,
    p_TongDienTich DECIMAL(18, 2) DEFAULT NULL,
    p_MaTinhTrangCSVC INT DEFAULT NULL,
    p_SoPhongOChoSinhVien INT DEFAULT NULL,
    p_NamDuaVaoSuDung INT DEFAULT NULL,
    p_MaTinhTrangSuDung INT DEFAULT NULL,
    p_NgayChuyenTrangThai VARCHAR(10) DEFAULT NULL,
    p_DiaChi VARCHAR(255) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    -- Check existence
    IF NOT EXISTS (SELECT 1 FROM KyTucXa WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- Validate FK
    IF p_MaHinhThucSoHuu IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_HinhThucSoHuu WHERE Ma = p_MaHinhThucSoHuu) THEN
        RETURN QUERY SELECT ('ERROR|MaHinhThucSoHuu|Mã hình thức sở hữu ''' || p_MaHinhThucSoHuu || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaTinhTrangSuDung IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_TrangThaiSuDungCSVC WHERE Ma = p_MaTinhTrangSuDung) THEN
        RETURN QUERY SELECT ('ERROR|MaTinhTrangSuDung|Mã trạng thái sử dụng ''' || p_MaTinhTrangSuDung || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaTinhTrangCSVC IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_TinhTrangCSVC WHERE Ma = p_MaTinhTrangCSVC) THEN
        RETURN QUERY SELECT ('ERROR|MaTinhTrangCSVC|Mã tình trạng CSVC ''' || p_MaTinhTrangCSVC || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;

    UPDATE KyTucXa SET
        MaKyTucXa = COALESCE(p_MaKyTucXa, MaKyTucXa),
        MaHinhThucSoHuu = COALESCE(p_MaHinhThucSoHuu, MaHinhThucSoHuu),
        NamDuaVaoSuDung = COALESCE(p_NamDuaVaoSuDung, NamDuaVaoSuDung),
        DiaChi = COALESCE(p_DiaChi, DiaChi),
        MaTinhTrangSuDung = COALESCE(p_MaTinhTrangSuDung, MaTinhTrangSuDung),
        NgayChuyenTrangThai = COALESCE(p_NgayChuyenTrangThai, NgayChuyenTrangThai),
        TongSoChoO = COALESCE(p_TongSoChoO, TongSoChoO),
        TongDienTich = COALESCE(p_TongDienTich, TongDienTich),
        MaTinhTrangCSVC = COALESCE(p_MaTinhTrangCSVC, MaTinhTrangCSVC),
        SoPhongO = COALESCE(p_SoPhongOChoSinhVien, SoPhongO),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
