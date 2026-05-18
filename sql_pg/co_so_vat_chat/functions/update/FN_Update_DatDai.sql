-- =============================================
-- Function: FN_Update_DatDai
-- Mô tả: Cập nhật thông tin đất đai theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_DatDai(
    p_ID INT,
    p_MaGiayChungNhanQuyenSoHuu VARCHAR(50) DEFAULT NULL,
    p_DienTichDat DECIMAL(18, 2) DEFAULT NULL,
    p_MaHinhThucSuDung INT DEFAULT NULL,
    p_TenNguoiSoHuu VARCHAR(255) DEFAULT NULL,
    p_MinhChungQuyenSoHuu VARCHAR(255) DEFAULT NULL,
    p_MaMucDichSuDungDat INT DEFAULT NULL,
    p_NamBatDauSuDung INT DEFAULT NULL,
    p_ThoiGianSuDung INT DEFAULT NULL,
    p_DienTichDatDaSuDung DECIMAL(18, 2) DEFAULT NULL,
    p_MaTinhTrangSuDung INT DEFAULT NULL,
    p_NgayChuyenTrangThai VARCHAR(10) DEFAULT NULL,
    p_MaTinhThanhPho INT DEFAULT NULL,
    p_MaXaPhuong INT DEFAULT NULL,
    p_DiaChi VARCHAR(255) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    -- Check existence
    IF NOT EXISTS (SELECT 1 FROM DatDai WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- Validate FK
    IF p_MaHinhThucSuDung IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_HinhThucSuDung WHERE Ma = p_MaHinhThucSuDung) THEN
        RETURN QUERY SELECT ('ERROR|MaHinhThucSuDung|Mã hình thức sử dụng ''' || p_MaHinhThucSuDung || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaMucDichSuDungDat IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_MucDichSuDungDat WHERE Ma = p_MaMucDichSuDungDat) THEN
        RETURN QUERY SELECT ('ERROR|MaMucDichSuDungDat|Mã mục đích sử dụng đất ''' || p_MaMucDichSuDungDat || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaTinhTrangSuDung IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_TrangThaiSuDungCSVC WHERE Ma = p_MaTinhTrangSuDung) THEN
        RETURN QUERY SELECT ('ERROR|MaTinhTrangSuDung|Mã trạng thái sử dụng ''' || p_MaTinhTrangSuDung || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaTinhThanhPho IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_TinhThanhPho WHERE ID = p_MaTinhThanhPho) THEN
        RETURN QUERY SELECT ('ERROR|MaTinhThanhPho|Mã tỉnh thành phố ''' || p_MaTinhThanhPho || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaXaPhuong IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_XaPhuong WHERE ID = p_MaXaPhuong) THEN
        RETURN QUERY SELECT ('ERROR|MaXaPhuong|Mã xã phường ''' || p_MaXaPhuong || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;

    UPDATE DatDai SET
        MaGiayChungNhanQuyenSoHuu = COALESCE(p_MaGiayChungNhanQuyenSoHuu, MaGiayChungNhanQuyenSoHuu),
        DienTichDat = COALESCE(p_DienTichDat, DienTichDat),
        MaHinhThucSuDung = COALESCE(p_MaHinhThucSuDung, MaHinhThucSuDung),
        TenNguoiSoHuu = COALESCE(p_TenNguoiSoHuu, TenNguoiSoHuu),
        MinhChungQuyenSoHuu = COALESCE(p_MinhChungQuyenSoHuu, MinhChungQuyenSoHuu),
        MaMucDichSuDungDat = COALESCE(p_MaMucDichSuDungDat, MaMucDichSuDungDat),
        NamBatDauSuDung = COALESCE(p_NamBatDauSuDung, NamBatDauSuDung),
        ThoiGianSuDung = COALESCE(p_ThoiGianSuDung, ThoiGianSuDung),
        DienTichDatDaSuDung = COALESCE(p_DienTichDatDaSuDung, DienTichDatDaSuDung),
        MaTinhTrangSuDung = COALESCE(p_MaTinhTrangSuDung, MaTinhTrangSuDung),
        NgayChuyenTrangThai = COALESCE(p_NgayChuyenTrangThai, NgayChuyenTrangThai),
        MaTinhThanhPho = COALESCE(p_MaTinhThanhPho, MaTinhThanhPho),
        MaXaPhuong = COALESCE(p_MaXaPhuong, MaXaPhuong),
        DiaChi = COALESCE(p_DiaChi, DiaChi),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
