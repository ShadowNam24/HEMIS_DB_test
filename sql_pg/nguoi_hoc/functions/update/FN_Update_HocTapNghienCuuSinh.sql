-- =============================================
-- Function: FN_Update_HocTapNghienCuuSinh
-- Mô tả: Cập nhật thông tin học tập nghiên cứu sinh theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_HocTapNghienCuuSinh(
    p_HocTapNCSID INT,
    p_NguoiHocID INT DEFAULT NULL,
    p_MaHocVienNCS VARCHAR(50) DEFAULT NULL,
    p_MaDoiTuongDauVao INT DEFAULT NULL,
    p_MaSinhVienNam VARCHAR(2) DEFAULT NULL,
    p_MaCTDT VARCHAR(50) DEFAULT NULL,
    p_MaLoaiHinhDaoTao INT DEFAULT NULL,
    p_DaoTaoTuNam INT DEFAULT NULL,
    p_DaoTaoDenNam INT DEFAULT NULL,
    p_NgayNhapHoc VARCHAR(10) DEFAULT NULL,
    p_MaTrangThaiHoc VARCHAR(2) DEFAULT NULL,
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
    p_NgayQDHDBVCapTruong VARCHAR(10) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayNhapHocDate DATE := NULL;
    v_NgayChuyenTrangThaiDate DATE := NULL;
    v_NgayBaoVeCapTruongDate DATE := NULL;
    v_NgayBaoVeCapCoSoDate DATE := NULL;
    v_NgayQDCongNhanDate DATE := NULL;
    v_NgayQDHDBVCapCSDate DATE := NULL;
    v_NgayQDHDBVCapTruongDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM HocTapNghienCuuSinh WHERE ID = p_HocTapNCSID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_NgayNhapHoc IS NOT NULL AND p_NgayNhapHoc != '' THEN
        v_NgayNhapHocDate := TO_DATE(p_NgayNhapHoc, 'DD/MM/YYYY');
    END IF;
    IF p_NgayChuyenTrangThai IS NOT NULL AND p_NgayChuyenTrangThai != '' THEN
        v_NgayChuyenTrangThaiDate := TO_DATE(p_NgayChuyenTrangThai, 'DD/MM/YYYY');
    END IF;
    IF p_NgayBaoVeCapTruong IS NOT NULL AND p_NgayBaoVeCapTruong != '' THEN
        v_NgayBaoVeCapTruongDate := TO_DATE(p_NgayBaoVeCapTruong, 'DD/MM/YYYY');
    END IF;
    IF p_NgayBaoVeCapCoSo IS NOT NULL AND p_NgayBaoVeCapCoSo != '' THEN
        v_NgayBaoVeCapCoSoDate := TO_DATE(p_NgayBaoVeCapCoSo, 'DD/MM/YYYY');
    END IF;
    IF p_NgayQDCongNhan IS NOT NULL AND p_NgayQDCongNhan != '' THEN
        v_NgayQDCongNhanDate := TO_DATE(p_NgayQDCongNhan, 'DD/MM/YYYY');
    END IF;
    IF p_NgayQDHDBVCapCS IS NOT NULL AND p_NgayQDHDBVCapCS != '' THEN
        v_NgayQDHDBVCapCSDate := TO_DATE(p_NgayQDHDBVCapCS, 'DD/MM/YYYY');
    END IF;
    IF p_NgayQDHDBVCapTruong IS NOT NULL AND p_NgayQDHDBVCapTruong != '' THEN
        v_NgayQDHDBVCapTruongDate := TO_DATE(p_NgayQDHDBVCapTruong, 'DD/MM/YYYY');
    END IF;

    UPDATE HocTapNghienCuuSinh SET
        NguoiHocID = COALESCE(p_NguoiHocID, NguoiHocID),
        MaHocVienNCS = COALESCE(p_MaHocVienNCS, MaHocVienNCS),
        MaDoiTuongDauVao = COALESCE(p_MaDoiTuongDauVao, MaDoiTuongDauVao),
        MaSinhVienNam = COALESCE(p_MaSinhVienNam, MaSinhVienNam),
        MaCTDT = COALESCE(p_MaCTDT, MaCTDT),
        MaLoaiHinhDaoTao = COALESCE(p_MaLoaiHinhDaoTao, MaLoaiHinhDaoTao),
        DaoTaoTuNam = COALESCE(p_DaoTaoTuNam, DaoTaoTuNam),
        DaoTaoDenNam = COALESCE(p_DaoTaoDenNam, DaoTaoDenNam),
        NgayNhapHoc = COALESCE(v_NgayNhapHocDate, NgayNhapHoc),
        MaTrangThaiHoc = COALESCE(p_MaTrangThaiHoc, MaTrangThaiHoc),
        NgayChuyenTrangThai = COALESCE(v_NgayChuyenTrangThaiDate, NgayChuyenTrangThai),
        SoQDThoiHocBaoLuu = COALESCE(p_SoQDThoiHocBaoLuu, SoQDThoiHocBaoLuu),
        TenLuanVan = COALESCE(p_TenLuanVan, TenLuanVan),
        NgayBaoVeCapTruong = COALESCE(v_NgayBaoVeCapTruongDate, NgayBaoVeCapTruong),
        NgayBaoVeCapCoSo = COALESCE(v_NgayBaoVeCapCoSoDate, NgayBaoVeCapCoSo),
        QuyChuanNHD = COALESCE(p_QuyChuanNHD, QuyChuanNHD),
        CCCDNHDChinh = COALESCE(p_CCCDNHDChinh, CCCDNHDChinh),
        CCCDNHDPhu = COALESCE(p_CCCDNHDPhu, CCCDNHDPhu),
        SoQDCongNhan = COALESCE(p_SoQDCongNhan, SoQDCongNhan),
        NgayQDCongNhan = COALESCE(v_NgayQDCongNhanDate, NgayQDCongNhan),
        MaLoaiTotNghiep = COALESCE(p_MaLoaiTotNghiep, MaLoaiTotNghiep),
        SoQDHDBVCapCS = COALESCE(p_SoQDHDBVCapCS, SoQDHDBVCapCS),
        NgayQDHDBVCapCS = COALESCE(v_NgayQDHDBVCapCSDate, NgayQDHDBVCapCS),
        SoQDHDBVCapTruong = COALESCE(p_SoQDHDBVCapTruong, SoQDHDBVCapTruong),
        NgayQDHDBVCapTruong = COALESCE(v_NgayQDHDBVCapTruongDate, NgayQDHDBVCapTruong),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_HocTapNCSID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_HocTapNCSID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
