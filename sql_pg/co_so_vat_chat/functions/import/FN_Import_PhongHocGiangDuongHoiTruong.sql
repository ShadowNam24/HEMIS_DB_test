-- =============================================
-- Function: FN_Import_PhongHocGiangDuongHoiTruong
-- Mô tả: Import thông tin phòng học, giảng đường
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_PhongHocGiangDuongHoiTruong(
    p_MaPhongHocGiangDuongHoiTruong VARCHAR(50),
    p_TenPhongHocGiangDuongHoiTruong VARCHAR(255),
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
DECLARE
    v_PhongHocID INT;
    v_ExportResult VARCHAR(20);
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaPhongHocGiangDuongHoiTruong IS NULL OR TRIM(p_MaPhongHocGiangDuongHoiTruong) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaPhongHocGiangDuongHoiTruong|Mã phòng không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- ===== VALIDATE FK =====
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

    -- ===== SAFE DATE CONVERSIONS =====
    IF p_NgayChuyenTrangThai IS NOT NULL AND TRIM(p_NgayChuyenTrangThai) != '' THEN
        BEGIN
            PERFORM TO_DATE(p_NgayChuyenTrangThai, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayChuyenTrangThai|Định dạng ngày không hợp lệ. Yêu cầu dd/MM/yyyy')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM PhongHocGiangDuongHoiTruong WHERE MaPhongHocGiangDuongHoiTruong = p_MaPhongHocGiangDuongHoiTruong) THEN
        UPDATE PhongHocGiangDuongHoiTruong SET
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
        WHERE MaPhongHocGiangDuongHoiTruong = p_MaPhongHocGiangDuongHoiTruong;
        
        SELECT ID INTO v_PhongHocID FROM PhongHocGiangDuongHoiTruong WHERE MaPhongHocGiangDuongHoiTruong = p_MaPhongHocGiangDuongHoiTruong;
        v_ExportResult := 'UPDATED';
    ELSE
        INSERT INTO PhongHocGiangDuongHoiTruong (
            MaPhongHocGiangDuongHoiTruong, TenPhongHocGiangDuongHoiTruong, DienTich,
            MaHinhThucSoHuu, NamDuaVaoSuDung, DiaChi, MaTinhTrangSuDung,
            NgayChuyenTrangThai, QuyMoChoNgoi, MaTinhTrangCSVC,
            MaPhanLoaiCSVC, MaLoaiPhongHoc, MaLoaiDeAnChuongTrinh
        ) VALUES (
            p_MaPhongHocGiangDuongHoiTruong, p_TenPhongHocGiangDuongHoiTruong, p_DienTich,
            p_MaHinhThucSoHuu, p_NamDuaVaoSuDung, p_DiaChi, p_MaTinhTrangSuDung,
            p_NgayChuyenTrangThai, p_QuyMoChoNgoi, p_MaTinhTrangCSVC,
            p_MaPhanLoaiCSVC, p_MaLoaiPhongHoc, p_MaLoaiDeAnChuongTrinh
        )
        RETURNING ID INTO v_PhongHocID;
        v_ExportResult := 'INSERTED';
    END IF;

    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_PhongHocID;
EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
