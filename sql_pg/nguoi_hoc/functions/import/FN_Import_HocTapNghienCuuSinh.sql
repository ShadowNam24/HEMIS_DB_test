-- =============================================
-- Function: FN_Import_HocTapNghienCuuSinh
-- Mô tả: Import thông tin học tập NCS
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_HocTapNghienCuuSinh(
    p_HoTen VARCHAR(200),
    p_SoCCCD VARCHAR(20),
    p_MaDoiTuongDauVao INT,
    p_MaSinhVienNam VARCHAR(2),
    p_MaCTDT VARCHAR(50),
    p_MaLoaiHinhDaoTao INT,
    p_DaoTaoTuNam INT,
    p_DaoTaoDenNam INT,
    p_NgayNhapHoc VARCHAR(10),
    p_MaTrangThaiHoc VARCHAR(2),
    p_NgayChuyenTrangThai VARCHAR(10) DEFAULT NULL,
    p_SoQDThoiHocBaoLuu VARCHAR(100) DEFAULT NULL,
    p_TenLuanVan VARCHAR(1000) DEFAULT NULL,
    p_NgayBaoVeCapTruong VARCHAR(10) DEFAULT NULL,
    p_NgayBaoVeCapCoSo VARCHAR(10) DEFAULT NULL,
    p_QuyChuanNHD VARCHAR(200) DEFAULT NULL,
    p_CCCDNHDChinh VARCHAR(20) DEFAULT NULL,
    p_CCCDNHDPhu VARCHAR(20) DEFAULT NULL,
    p_SoQDCongNhan VARCHAR(100) DEFAULT NULL,
    p_NgayQDCongNhan VARCHAR(10) DEFAULT NULL,
    p_MaLoaiTotNghiep VARCHAR(2) DEFAULT NULL,
    p_SoQDHDBVCapCS VARCHAR(100) DEFAULT NULL,
    p_NgayQDHDBVCapCS VARCHAR(10) DEFAULT NULL,
    p_SoQDHDBVCapTruong VARCHAR(100) DEFAULT NULL,
    p_NgayQDHDBVCapTruong VARCHAR(10) DEFAULT NULL,
    p_MaHocVienNCS VARCHAR(50) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NguoiHocID INT;
    v_HoTenDB VARCHAR(200);
    v_NgayNhapHocDate DATE;
    v_NgayChuyenTrangThaiDate DATE := NULL;
    v_NgayBaoVeCapTruongDate DATE := NULL;
    v_NgayBaoVeCapCoSoDate DATE := NULL;
    v_NgayQDCongNhanDate DATE := NULL;
    v_NgayQDHDBVCapCSDate DATE := NULL;
    v_NgayQDHDBVCapTruongDate DATE := NULL;
    v_ExportResult VARCHAR(20);
    v_HocTapNghienCuuSinhID INT;
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_SoCCCD IS NULL OR TRIM(p_SoCCCD) = '' THEN
        RETURN QUERY SELECT 'ERROR|SoCCCD|Số CCCD không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_NgayNhapHoc IS NULL OR TRIM(p_NgayNhapHoc) = '' THEN
        RETURN QUERY SELECT 'ERROR|NgayNhapHoc|Ngày nhập học không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: NguoiHoc =====
    SELECT ID, HoVaTen INTO v_NguoiHocID, v_HoTenDB FROM NguoiHoc WHERE SoCCCD = p_SoCCCD;
    IF v_NguoiHocID IS NULL THEN
        RETURN QUERY SELECT ('ERROR|SoCCCD|Không tìm thấy người học với CCCD: ''' || p_SoCCCD || '''')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== Đối chiếu họ tên =====
    IF p_HoTen IS NOT NULL AND v_HoTenDB != p_HoTen THEN
        RETURN QUERY SELECT ('ERROR|HoTen|Họ tên không khớp! CCCD ' || p_SoCCCD || ' có họ tên "' || v_HoTenDB || '" trong hệ thống, nhưng file Excel ghi "' || p_HoTen || '"')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: MaDoiTuongDauVao =====
    IF p_MaDoiTuongDauVao IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_DoiTuongDauVao WHERE Ma = p_MaDoiTuongDauVao) THEN
            RETURN QUERY SELECT ('ERROR|MaDoiTuongDauVao|Mã đối tượng đầu vào ' || p_MaDoiTuongDauVao || ' không tồn tại trong DM_DoiTuongDauVao')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    -- ===== VALIDATE FK: MaSinhVienNam =====
    IF p_MaSinhVienNam IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_SinhVienNam WHERE Ma = p_MaSinhVienNam) THEN
            RETURN QUERY SELECT ('ERROR|MaSinhVienNam|Mã sinh viên năm ''' || p_MaSinhVienNam || ''' không tồn tại trong DM_SinhVienNam')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    -- ===== VALIDATE FK: MaLoaiHinhDaoTao =====
    IF p_MaLoaiHinhDaoTao IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_LoaiHinhDaoTao WHERE Ma = p_MaLoaiHinhDaoTao) THEN
            RETURN QUERY SELECT ('ERROR|MaLoaiHinhDaoTao|Mã loại hình đào tạo ' || p_MaLoaiHinhDaoTao || ' không tồn tại trong DM_LoaiHinhDaoTao')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    -- ===== VALIDATE FK: MaTrangThaiHoc =====
    IF p_MaTrangThaiHoc IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_TrangThaiHoc WHERE Ma = p_MaTrangThaiHoc) THEN
            RETURN QUERY SELECT ('ERROR|MaTrangThaiHoc|Mã trạng thái học ''' || p_MaTrangThaiHoc || ''' không tồn tại trong DM_TrangThaiHoc')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    -- ===== VALIDATE FK: MaLoaiTotNghiep (optional) =====
    IF p_MaLoaiTotNghiep IS NOT NULL AND TRIM(p_MaLoaiTotNghiep) != '' THEN
        IF NOT EXISTS (SELECT 1 FROM DM_LoaiTotNghiep WHERE Ma = p_MaLoaiTotNghiep) THEN
            RETURN QUERY SELECT ('ERROR|MaLoaiTotNghiep|Mã loại tốt nghiệp ''' || p_MaLoaiTotNghiep || ''' không tồn tại trong DM_LoaiTotNghiep')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    -- ===== SAFE DATE CONVERSIONS =====
    BEGIN
        v_NgayNhapHocDate := TO_DATE(p_NgayNhapHoc, 'DD/MM/YYYY');
    EXCEPTION WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|NgayNhapHoc|Định dạng ngày nhập học không hợp lệ: ''' || p_NgayNhapHoc || '''. Yêu cầu: dd/MM/yyyy')::VARCHAR(1000), NULL::INT;
        RETURN;
    END;
    
    IF p_NgayChuyenTrangThai IS NOT NULL AND TRIM(p_NgayChuyenTrangThai) != '' THEN
        BEGIN
            v_NgayChuyenTrangThaiDate := TO_DATE(p_NgayChuyenTrangThai, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayChuyenTrangThai|Định dạng ngày chuyển trạng thái không hợp lệ: ''' || p_NgayChuyenTrangThai || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_NgayBaoVeCapTruong IS NOT NULL AND TRIM(p_NgayBaoVeCapTruong) != '' THEN
        BEGIN
            v_NgayBaoVeCapTruongDate := TO_DATE(p_NgayBaoVeCapTruong, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayBaoVeCapTruong|Định dạng ngày bảo vệ cấp trường không hợp lệ: ''' || p_NgayBaoVeCapTruong || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_NgayBaoVeCapCoSo IS NOT NULL AND TRIM(p_NgayBaoVeCapCoSo) != '' THEN
        BEGIN
            v_NgayBaoVeCapCoSoDate := TO_DATE(p_NgayBaoVeCapCoSo, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayBaoVeCapCoSo|Định dạng ngày bảo vệ cấp cơ sở không hợp lệ: ''' || p_NgayBaoVeCapCoSo || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_NgayQDCongNhan IS NOT NULL AND TRIM(p_NgayQDCongNhan) != '' THEN
        BEGIN
            v_NgayQDCongNhanDate := TO_DATE(p_NgayQDCongNhan, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayQDCongNhan|Định dạng ngày QĐ công nhận không hợp lệ: ''' || p_NgayQDCongNhan || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_NgayQDHDBVCapCS IS NOT NULL AND TRIM(p_NgayQDHDBVCapCS) != '' THEN
        BEGIN
            v_NgayQDHDBVCapCSDate := TO_DATE(p_NgayQDHDBVCapCS, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayQDHDBVCapCS|Định dạng ngày QĐ HĐBV cấp CS không hợp lệ: ''' || p_NgayQDHDBVCapCS || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_NgayQDHDBVCapTruong IS NOT NULL AND TRIM(p_NgayQDHDBVCapTruong) != '' THEN
        BEGIN
            v_NgayQDHDBVCapTruongDate := TO_DATE(p_NgayQDHDBVCapTruong, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayQDHDBVCapTruong|Định dạng ngày QĐ HĐBV cấp trường không hợp lệ: ''' || p_NgayQDHDBVCapTruong || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM HocTapNghienCuuSinh WHERE NguoiHocID = v_NguoiHocID) THEN
        UPDATE HocTapNghienCuuSinh SET
            MaDoiTuongDauVao = p_MaDoiTuongDauVao,
            MaSinhVienNam = p_MaSinhVienNam,
            MaCTDT = p_MaCTDT,
            MaLoaiHinhDaoTao = p_MaLoaiHinhDaoTao,
            DaoTaoTuNam = p_DaoTaoTuNam,
            DaoTaoDenNam = p_DaoTaoDenNam,
            NgayNhapHoc = v_NgayNhapHocDate,
            MaTrangThaiHoc = p_MaTrangThaiHoc,
            NgayChuyenTrangThai = v_NgayChuyenTrangThaiDate,
            SoQDThoiHocBaoLuu = p_SoQDThoiHocBaoLuu,
            TenLuanVan = p_TenLuanVan,
            NgayBaoVeCapTruong = v_NgayBaoVeCapTruongDate,
            NgayBaoVeCapCoSo = v_NgayBaoVeCapCoSoDate,
            QuyChuanNHD = p_QuyChuanNHD,
            CCCDNHDChinh = p_CCCDNHDChinh,
            CCCDNHDPhu = p_CCCDNHDPhu,
            SoQDCongNhan = p_SoQDCongNhan,
            NgayQDCongNhan = v_NgayQDCongNhanDate,
            MaLoaiTotNghiep = p_MaLoaiTotNghiep,
            SoQDHDBVCapCS = p_SoQDHDBVCapCS,
            NgayQDHDBVCapCS = v_NgayQDHDBVCapCSDate,
            SoQDHDBVCapTruong = p_SoQDHDBVCapTruong,
            NgayQDHDBVCapTruong = v_NgayQDHDBVCapTruongDate,
            MaHocVienNCS = p_MaHocVienNCS,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE NguoiHocID = v_NguoiHocID;
        
        SELECT ID INTO v_HocTapNghienCuuSinhID FROM HocTapNghienCuuSinh WHERE NguoiHocID = v_NguoiHocID;
        v_ExportResult := 'UPDATED';
    ELSE
        INSERT INTO HocTapNghienCuuSinh (
            NguoiHocID, MaHocVienNCS, MaDoiTuongDauVao, MaSinhVienNam, MaCTDT,
            MaLoaiHinhDaoTao, DaoTaoTuNam, DaoTaoDenNam, NgayNhapHoc, MaTrangThaiHoc,
            NgayChuyenTrangThai, SoQDThoiHocBaoLuu, TenLuanVan, NgayBaoVeCapTruong,
            NgayBaoVeCapCoSo, QuyChuanNHD, CCCDNHDChinh, CCCDNHDPhu, SoQDCongNhan,
            NgayQDCongNhan, MaLoaiTotNghiep, SoQDHDBVCapCS, NgayQDHDBVCapCS,
            SoQDHDBVCapTruong, NgayQDHDBVCapTruong
        ) VALUES (
            v_NguoiHocID, p_MaHocVienNCS, p_MaDoiTuongDauVao, p_MaSinhVienNam, p_MaCTDT,
            p_MaLoaiHinhDaoTao, p_DaoTaoTuNam, p_DaoTaoDenNam, v_NgayNhapHocDate, p_MaTrangThaiHoc,
            v_NgayChuyenTrangThaiDate, p_SoQDThoiHocBaoLuu, p_TenLuanVan, v_NgayBaoVeCapTruongDate,
            v_NgayBaoVeCapCoSoDate, p_QuyChuanNHD, p_CCCDNHDChinh, p_CCCDNHDPhu, p_SoQDCongNhan,
            v_NgayQDCongNhanDate, p_MaLoaiTotNghiep, p_SoQDHDBVCapCS, v_NgayQDHDBVCapCSDate,
            p_SoQDHDBVCapTruong, v_NgayQDHDBVCapTruongDate
        )
        RETURNING ID INTO v_HocTapNghienCuuSinhID;
        v_ExportResult := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_HocTapNghienCuuSinhID;
EXCEPTION
    WHEN unique_violation THEN
        RETURN QUERY SELECT ('ERROR|unique_violation|Mã học viên NCS "' || p_MaHocVienNCS || '" đã tồn tại')::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
