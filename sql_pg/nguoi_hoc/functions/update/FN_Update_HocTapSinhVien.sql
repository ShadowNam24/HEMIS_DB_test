-- =============================================
-- Function: FN_Update_HocTapSinhVien
-- Mô tả: Cập nhật thông tin học tập sinh viên theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_HocTapSinhVien(
    -- Tham so bat buoc
    p_HocTapSinhVienID INT,
    -- Cac truong co the cap nhat
    p_NguoiHocID INT DEFAULT NULL,
    p_MaSinhVien VARCHAR(50) DEFAULT NULL,
    p_MaDoiTuongDauVao INT DEFAULT NULL,
    p_SoQDTrungTuyen VARCHAR(100) DEFAULT NULL,
    p_NgayKyQDTrungTuyen VARCHAR(10) DEFAULT NULL,
    p_MaSinhVienNam VARCHAR(2) DEFAULT NULL,
    p_KetQuaTuyenSinh VARCHAR(500) DEFAULT NULL,
    p_MaCTDT VARCHAR(50) DEFAULT NULL,
    p_MaLoaiHinhDaoTao INT DEFAULT NULL,
    p_DaoTaoTuNam INT DEFAULT NULL,
    p_DaoTaoDenNam INT DEFAULT NULL,
    p_Khoa VARCHAR(200) DEFAULT NULL,
    p_LopSinhHoat VARCHAR(100) DEFAULT NULL,
    p_BangTNLienThong INT DEFAULT NULL, -- FK DM_LuaChon
    p_ONoiTru INT DEFAULT NULL,         -- FK DM_LuaChon
    p_NgayNhapHoc VARCHAR(10) DEFAULT NULL,
    p_MaTrangThaiHoc VARCHAR(2) DEFAULT NULL,
    p_NgayChuyenTrangThai VARCHAR(10) DEFAULT NULL,
    p_SoQDThoiHocBaoLuu VARCHAR(100) DEFAULT NULL,
    p_ThoiGianTotNghiep VARCHAR(10) DEFAULT NULL,
    p_MaLoaiTotNghiep VARCHAR(2) DEFAULT NULL,
    p_SoQDTotNghiep VARCHAR(100) DEFAULT NULL,
    p_NgayQDCongNhanTN VARCHAR(10) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayKyQDTrungTuyenDate DATE := NULL;
    v_NgayNhapHocDate DATE := NULL;
    v_NgayChuyenTrangThaiDate DATE := NULL;
    v_ThoiGianTotNghiepDate DATE := NULL;
    v_NgayQDCongNhanTNDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM HocTapSinhVien WHERE ID = p_HocTapSinhVienID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_BangTNLienThong IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_LuaChon WHERE Ma = p_BangTNLienThong) THEN
         RETURN QUERY SELECT ('ERROR|BangTNLienThong|Mã lựa chọn ' || p_BangTNLienThong || ' không tồn tại')::VARCHAR(1000), NULL::INT;
         RETURN;
    END IF;

    IF p_ONoiTru IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_LuaChon WHERE Ma = p_ONoiTru) THEN
         RETURN QUERY SELECT ('ERROR|ONoiTru|Mã lựa chọn ' || p_ONoiTru || ' không tồn tại')::VARCHAR(1000), NULL::INT;
         RETURN;
    END IF;

    IF p_NgayKyQDTrungTuyen IS NOT NULL AND p_NgayKyQDTrungTuyen != '' THEN
        v_NgayKyQDTrungTuyenDate := TO_DATE(p_NgayKyQDTrungTuyen, 'DD/MM/YYYY');
    END IF;
    
    IF p_NgayNhapHoc IS NOT NULL AND p_NgayNhapHoc != '' THEN
        v_NgayNhapHocDate := TO_DATE(p_NgayNhapHoc, 'DD/MM/YYYY');
    END IF;
    
    IF p_NgayChuyenTrangThai IS NOT NULL AND p_NgayChuyenTrangThai != '' THEN
        v_NgayChuyenTrangThaiDate := TO_DATE(p_NgayChuyenTrangThai, 'DD/MM/YYYY');
    END IF;
    
    IF p_ThoiGianTotNghiep IS NOT NULL AND p_ThoiGianTotNghiep != '' THEN
        v_ThoiGianTotNghiepDate := TO_DATE(p_ThoiGianTotNghiep, 'DD/MM/YYYY');
    END IF;
    
    IF p_NgayQDCongNhanTN IS NOT NULL AND p_NgayQDCongNhanTN != '' THEN
        v_NgayQDCongNhanTNDate := TO_DATE(p_NgayQDCongNhanTN, 'DD/MM/YYYY');
    END IF;

    UPDATE HocTapSinhVien SET
        NguoiHocID = COALESCE(p_NguoiHocID, NguoiHocID),
        MaSinhVien = COALESCE(p_MaSinhVien, MaSinhVien),
        MaDoiTuongDauVao = COALESCE(p_MaDoiTuongDauVao, MaDoiTuongDauVao),
        SoQDTrungTuyen = COALESCE(p_SoQDTrungTuyen, SoQDTrungTuyen),
        NgayKyQDTrungTuyen = COALESCE(v_NgayKyQDTrungTuyenDate, NgayKyQDTrungTuyen),
        MaSinhVienNam = COALESCE(p_MaSinhVienNam, MaSinhVienNam),
        KetQuaTuyenSinh = COALESCE(p_KetQuaTuyenSinh, KetQuaTuyenSinh),
        MaCTDT = COALESCE(p_MaCTDT, MaCTDT),
        MaLoaiHinhDaoTao = COALESCE(p_MaLoaiHinhDaoTao, MaLoaiHinhDaoTao),
        DaoTaoTuNam = COALESCE(p_DaoTaoTuNam, DaoTaoTuNam),
        DaoTaoDenNam = COALESCE(p_DaoTaoDenNam, DaoTaoDenNam),
        Khoa = COALESCE(p_Khoa, Khoa),
        LopSinhHoat = COALESCE(p_LopSinhHoat, LopSinhHoat),
        BangTNLienThong = COALESCE(p_BangTNLienThong, BangTNLienThong),
        ONoiTru = COALESCE(p_ONoiTru, ONoiTru),
        NgayNhapHoc = COALESCE(v_NgayNhapHocDate, NgayNhapHoc),
        MaTrangThaiHoc = COALESCE(p_MaTrangThaiHoc, MaTrangThaiHoc),
        NgayChuyenTrangThai = COALESCE(v_NgayChuyenTrangThaiDate, NgayChuyenTrangThai),
        SoQDThoiHocBaoLuu = COALESCE(p_SoQDThoiHocBaoLuu, SoQDThoiHocBaoLuu),
        ThoiGianTotNghiep = COALESCE(v_ThoiGianTotNghiepDate, ThoiGianTotNghiep),
        MaLoaiTotNghiep = COALESCE(p_MaLoaiTotNghiep, MaLoaiTotNghiep),
        SoQDTotNghiep = COALESCE(p_SoQDTotNghiep, SoQDTotNghiep),
        NgayQDCongNhanTN = COALESCE(v_NgayQDCongNhanTNDate, NgayQDCongNhanTN),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_HocTapSinhVienID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_HocTapSinhVienID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
