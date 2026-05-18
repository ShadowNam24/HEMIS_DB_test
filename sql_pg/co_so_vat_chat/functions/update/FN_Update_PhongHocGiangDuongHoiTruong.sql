-- =============================================
-- Function: FN_Update_PhongHocGiangDuongHoiTruong
-- Mô tả: Cập nhật thông tin phòng học theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_PhongHocGiangDuongHoiTruong(
    p_ID INT,
    p_MaPhongHocGiangDuongHoiTruong VARCHAR(50) DEFAULT NULL,
    p_TenPhongHocGiangDuongHoiTruong VARCHAR(255) DEFAULT NULL,
    p_DienTich DECIMAL(18, 2) DEFAULT NULL,
    p_MaHinhThucSoHuu INT DEFAULT NULL,
    p_QuyMoChoNgoi INT DEFAULT NULL,
    p_MaTinhTrangCSVC INT DEFAULT NULL,
    p_MaPhanLoaiCSVC INT DEFAULT NULL,
    p_MaLoaiPhongHoc INT DEFAULT NULL,
    p_MaLoaiDeAnChuongTrinh INT DEFAULT NULL,
    p_NamDuaVaoSuDung INT DEFAULT NULL,
    p_MaTinhTrangSuDung INT DEFAULT NULL,
    p_NgayChuyenTrangThai VARCHAR(10) DEFAULT NULL,
    p_DiaChi VARCHAR(255) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    -- Check existence
    IF NOT EXISTS (SELECT 1 FROM PhongHocGiangDuongHoiTruong WHERE ID = p_ID) THEN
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
    IF p_MaPhanLoaiCSVC IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_PhanLoaiCSVC WHERE Ma = p_MaPhanLoaiCSVC) THEN
        RETURN QUERY SELECT ('ERROR|MaPhanLoaiCSVC|Mã phân loại CSVC ''' || p_MaPhanLoaiCSVC || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaLoaiPhongHoc IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_LoaiPhongHoc WHERE Ma = p_MaLoaiPhongHoc) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiPhongHoc|Mã loại phòng học ''' || p_MaLoaiPhongHoc || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaLoaiDeAnChuongTrinh IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_LoaiDeAnChuongTrinh WHERE Ma = p_MaLoaiDeAnChuongTrinh) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiDeAnChuongTrinh|Mã loại đề án ''' || p_MaLoaiDeAnChuongTrinh || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;

    UPDATE PhongHocGiangDuongHoiTruong SET
        MaPhongHocGiangDuongHoiTruong = COALESCE(p_MaPhongHocGiangDuongHoiTruong, MaPhongHocGiangDuongHoiTruong),
        TenPhongHocGiangDuongHoiTruong = COALESCE(p_TenPhongHocGiangDuongHoiTruong, TenPhongHocGiangDuongHoiTruong),
        DienTich = COALESCE(p_DienTich, DienTich),
        MaHinhThucSoHuu = COALESCE(p_MaHinhThucSoHuu, MaHinhThucSoHuu),
        NamDuaVaoSuDung = COALESCE(p_NamDuaVaoSuDung, NamDuaVaoSuDung),
        DiaChi = COALESCE(p_DiaChi, DiaChi),
        MaTinhTrangSuDung = COALESCE(p_MaTinhTrangSuDung, MaTinhTrangSuDung),
        NgayChuyenTrangThai = COALESCE(p_NgayChuyenTrangThai, NgayChuyenTrangThai),
        QuyMoChoNgoi = COALESCE(p_QuyMoChoNgoi, QuyMoChoNgoi),
        MaTinhTrangCSVC = COALESCE(p_MaTinhTrangCSVC, MaTinhTrangCSVC),
        MaPhanLoaiCSVC = COALESCE(p_MaPhanLoaiCSVC, MaPhanLoaiCSVC),
        MaLoaiPhongHoc = COALESCE(p_MaLoaiPhongHoc, MaLoaiPhongHoc),
        MaLoaiDeAnChuongTrinh = COALESCE(p_MaLoaiDeAnChuongTrinh, MaLoaiDeAnChuongTrinh),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
