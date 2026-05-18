-- =============================================
-- Function: FN_Import_HocTapSinhVien
-- Mô tả: Import thông tin học tập sinh viên
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_HocTapSinhVien(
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
    p_SoQDTrungTuyen VARCHAR(100) DEFAULT NULL,
    p_NgayKyQDTrungTuyen VARCHAR(10) DEFAULT NULL,
    p_KetQuaTuyenSinh VARCHAR(500) DEFAULT NULL,
    p_Khoa VARCHAR(200) DEFAULT NULL,
    p_LopSinhHoat VARCHAR(100) DEFAULT NULL,
    p_BangTNLienThong INT DEFAULT 2, 
    p_ONoiTru INT DEFAULT 2,
    p_NgayChuyenTrangThai VARCHAR(10) DEFAULT NULL,
    p_SoQDThoiHocBaoLuu VARCHAR(100) DEFAULT NULL,
    p_ThoiGianTotNghiep VARCHAR(10) DEFAULT NULL,
    p_MaLoaiTotNghiep VARCHAR(2) DEFAULT NULL,
    p_SoQDTotNghiep VARCHAR(100) DEFAULT NULL,
    p_NgayQDCongNhanTN VARCHAR(10) DEFAULT NULL,
    p_MaSinhVien VARCHAR(50) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NguoiHocID INT;
    v_HoTenDB VARCHAR(200);
    v_NgayKyQDTrungTuyenDate DATE := NULL;
    v_NgayNhapHocDate DATE;
    v_NgayChuyenTrangThaiDate DATE := NULL;
    v_ThoiGianTotNghiepDate DATE := NULL;
    v_NgayQDCongNhanTNDate DATE := NULL;
    v_ExportResult VARCHAR(20);
    v_HocTapSinhVienID INT;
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

    -- ===== VALIDATE FK: BangTNLienThong (optional) =====
    IF p_BangTNLienThong IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_LuaChon WHERE Ma = p_BangTNLienThong) THEN
            RETURN QUERY SELECT ('ERROR|BangTNLienThong|Mã lựa chọn ' || p_BangTNLienThong || ' không tồn tại trong DM_LuaChon')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;

    -- ===== VALIDATE FK: ONoiTru (optional) =====
    IF p_ONoiTru IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_LuaChon WHERE Ma = p_ONoiTru) THEN
            RETURN QUERY SELECT ('ERROR|ONoiTru|Mã lựa chọn ' || p_ONoiTru || ' không tồn tại trong DM_LuaChon')::VARCHAR(1000), NULL::INT;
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
    
    IF p_NgayKyQDTrungTuyen IS NOT NULL AND TRIM(p_NgayKyQDTrungTuyen) != '' THEN
        BEGIN
            v_NgayKyQDTrungTuyenDate := TO_DATE(p_NgayKyQDTrungTuyen, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayKyQDTrungTuyen|Định dạng ngày ký QĐ trúng tuyển không hợp lệ: ''' || p_NgayKyQDTrungTuyen || '''') ::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_NgayChuyenTrangThai IS NOT NULL AND TRIM(p_NgayChuyenTrangThai) != '' THEN
        BEGIN
            v_NgayChuyenTrangThaiDate := TO_DATE(p_NgayChuyenTrangThai, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayChuyenTrangThai|Định dạng ngày chuyển trạng thái không hợp lệ: ''' || p_NgayChuyenTrangThai || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_ThoiGianTotNghiep IS NOT NULL AND TRIM(p_ThoiGianTotNghiep) != '' THEN
        BEGIN
            v_ThoiGianTotNghiepDate := TO_DATE(p_ThoiGianTotNghiep, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|ThoiGianTotNghiep|Định dạng thời gian tốt nghiệp không hợp lệ: ''' || p_ThoiGianTotNghiep || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_NgayQDCongNhanTN IS NOT NULL AND TRIM(p_NgayQDCongNhanTN) != '' THEN
        BEGIN
            v_NgayQDCongNhanTNDate := TO_DATE(p_NgayQDCongNhanTN, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayQDCongNhanTN|Định dạng ngày QĐ công nhận TN không hợp lệ: ''' || p_NgayQDCongNhanTN || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM HocTapSinhVien WHERE NguoiHocID = v_NguoiHocID) THEN
        UPDATE HocTapSinhVien SET
            MaDoiTuongDauVao = p_MaDoiTuongDauVao,
            SoQDTrungTuyen = p_SoQDTrungTuyen,
            NgayKyQDTrungTuyen = v_NgayKyQDTrungTuyenDate,
            MaSinhVienNam = p_MaSinhVienNam,
            KetQuaTuyenSinh = p_KetQuaTuyenSinh,
            MaCTDT = p_MaCTDT,
            MaLoaiHinhDaoTao = p_MaLoaiHinhDaoTao,
            DaoTaoTuNam = p_DaoTaoTuNam,
            DaoTaoDenNam = p_DaoTaoDenNam,
            Khoa = p_Khoa,
            LopSinhHoat = p_LopSinhHoat,
            BangTNLienThong = p_BangTNLienThong,
            ONoiTru = p_ONoiTru,
            NgayNhapHoc = v_NgayNhapHocDate,
            MaTrangThaiHoc = p_MaTrangThaiHoc,
            NgayChuyenTrangThai = v_NgayChuyenTrangThaiDate,
            SoQDThoiHocBaoLuu = p_SoQDThoiHocBaoLuu,
            ThoiGianTotNghiep = v_ThoiGianTotNghiepDate,
            MaLoaiTotNghiep = p_MaLoaiTotNghiep,
            SoQDTotNghiep = p_SoQDTotNghiep,
            NgayQDCongNhanTN = v_NgayQDCongNhanTNDate,
            MaSinhVien = p_MaSinhVien,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE NguoiHocID = v_NguoiHocID;
        
        SELECT ID INTO v_HocTapSinhVienID FROM HocTapSinhVien WHERE NguoiHocID = v_NguoiHocID;
        v_ExportResult := 'UPDATED';
    ELSE
        INSERT INTO HocTapSinhVien (
            NguoiHocID, MaSinhVien, MaDoiTuongDauVao, SoQDTrungTuyen, NgayKyQDTrungTuyen,
            MaSinhVienNam, KetQuaTuyenSinh, MaCTDT, MaLoaiHinhDaoTao,
            DaoTaoTuNam, DaoTaoDenNam, Khoa, LopSinhHoat, BangTNLienThong,
            ONoiTru, NgayNhapHoc, MaTrangThaiHoc, NgayChuyenTrangThai,
            SoQDThoiHocBaoLuu, ThoiGianTotNghiep, MaLoaiTotNghiep,
            SoQDTotNghiep, NgayQDCongNhanTN
        ) VALUES (
            v_NguoiHocID, p_MaSinhVien, p_MaDoiTuongDauVao, p_SoQDTrungTuyen, v_NgayKyQDTrungTuyenDate,
            p_MaSinhVienNam, p_KetQuaTuyenSinh, p_MaCTDT, p_MaLoaiHinhDaoTao,
            p_DaoTaoTuNam, p_DaoTaoDenNam, p_Khoa, p_LopSinhHoat, p_BangTNLienThong,
            p_ONoiTru, v_NgayNhapHocDate, p_MaTrangThaiHoc, v_NgayChuyenTrangThaiDate,
            p_SoQDThoiHocBaoLuu, v_ThoiGianTotNghiepDate, p_MaLoaiTotNghiep,
            p_SoQDTotNghiep, v_NgayQDCongNhanTNDate
        )
        RETURNING ID INTO v_HocTapSinhVienID;
        v_ExportResult := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_HocTapSinhVienID;
EXCEPTION
    WHEN unique_violation THEN
        RETURN QUERY SELECT ('ERROR|unique_violation|Mã sinh viên "' || p_MaSinhVien || '" đã tồn tại')::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
