-- =============================================
-- Function: FN_Import_DatDai
-- Mô tả: Import thông tin đất đai
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_DatDai(
    p_MaGiayChungNhanQuyenSoHuu VARCHAR(50),
    p_DienTichDat DECIMAL(18, 2),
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
DECLARE
    v_DatDaiID INT;
    v_ExportResult VARCHAR(20);
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaGiayChungNhanQuyenSoHuu IS NULL OR TRIM(p_MaGiayChungNhanQuyenSoHuu) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaGiayChungNhanQuyenSoHuu|Mã giấy chứng nhận không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- ===== VALIDATE FK =====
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
    IF EXISTS (SELECT 1 FROM DatDai WHERE MaGiayChungNhanQuyenSoHuu = p_MaGiayChungNhanQuyenSoHuu) THEN
        UPDATE DatDai SET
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
        WHERE MaGiayChungNhanQuyenSoHuu = p_MaGiayChungNhanQuyenSoHuu;
        
        SELECT ID INTO v_DatDaiID FROM DatDai WHERE MaGiayChungNhanQuyenSoHuu = p_MaGiayChungNhanQuyenSoHuu;
        v_ExportResult := 'UPDATED';
    ELSE
        INSERT INTO DatDai (
            MaGiayChungNhanQuyenSoHuu, DienTichDat, MaHinhThucSuDung, TenNguoiSoHuu,
            MinhChungQuyenSoHuu, MaMucDichSuDungDat, NamBatDauSuDung, ThoiGianSuDung,
            DienTichDatDaSuDung, MaTinhTrangSuDung, NgayChuyenTrangThai,
            MaTinhThanhPho, MaXaPhuong, DiaChi
        ) VALUES (
            p_MaGiayChungNhanQuyenSoHuu, p_DienTichDat, p_MaHinhThucSuDung, p_TenNguoiSoHuu,
            p_MinhChungQuyenSoHuu, p_MaMucDichSuDungDat, p_NamBatDauSuDung, p_ThoiGianSuDung,
            p_DienTichDatDaSuDung, p_MaTinhTrangSuDung, p_NgayChuyenTrangThai,
            p_MaTinhThanhPho, p_MaXaPhuong, p_DiaChi
        )
        RETURNING ID INTO v_DatDaiID;
        v_ExportResult := 'INSERTED';
    END IF;

    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_DatDaiID;
EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
