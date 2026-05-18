-- =============================================
-- Function: FN_Update_DuLieuTrungTuyen
-- Mô tả: Cập nhật dữ liệu trúng tuyển theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_DuLieuTrungTuyen(
    p_ID INT,
    p_SoCCCD VARCHAR(20) DEFAULT NULL,
    p_HoVaTen VARCHAR(200) DEFAULT NULL,
    p_MaTuyenSinh VARCHAR(50) DEFAULT NULL,
    p_MaChuongTrinhDaoTao VARCHAR(50) DEFAULT NULL,
    p_KhoaDaoTaoTrungTuyen VARCHAR(50) DEFAULT NULL,
    p_MaDoiTuongTuyenSinh INT DEFAULT NULL,
    p_MaHinhThucTuyenSinh INT DEFAULT NULL,
    p_MaDoiTuongUuTien VARCHAR(2) DEFAULT NULL,
    p_MaKhuVucTuyenSinh INT DEFAULT NULL,
    p_TruongTHPT VARCHAR(500) DEFAULT NULL,
    p_ToHopMonTrungTuyen VARCHAR(200) DEFAULT NULL,
    p_DiemMon1 DECIMAL(4,2) DEFAULT NULL,
    p_DiemMon2 DECIMAL(4,2) DEFAULT NULL,
    p_DiemMon3 DECIMAL(4,2) DEFAULT NULL,
    p_DiemUuTien DECIMAL(4,2) DEFAULT NULL,
    p_TongDiemXetTuyen DECIMAL(5,2) DEFAULT NULL,
    p_SoQuyetDinhTrungTuyen VARCHAR(100) DEFAULT NULL,
    p_NgayBanHanhQDTrungTuyen VARCHAR(10) DEFAULT NULL,
    p_MaCTDTTotNghiepDaiHoc VARCHAR(50) DEFAULT NULL,
    p_MaNganhTotNghiepDaiHoc VARCHAR(20) DEFAULT NULL,
    p_MaCTDTTotNghiepThacSi VARCHAR(50) DEFAULT NULL,
    p_MaNganhTotNghiepThacSi VARCHAR(20) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayBanHanhDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM DuLieuTrungTuyen WHERE DuLieuTrungTuyen.ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(20), NULL::INT;
        RETURN;
    END IF;

    IF p_NgayBanHanhQDTrungTuyen IS NOT NULL AND p_NgayBanHanhQDTrungTuyen != '' THEN
        v_NgayBanHanhDate := TO_DATE(p_NgayBanHanhQDTrungTuyen, 'DD/MM/YYYY');
    END IF;

    -- ===== VALIDATE FK =====
    IF p_MaChuongTrinhDaoTao IS NOT NULL AND TRIM(p_MaChuongTrinhDaoTao) != '' THEN
        IF NOT EXISTS (SELECT 1 FROM ChuongTrinhDaoTao WHERE MaChuongTrinhDaoTao = p_MaChuongTrinhDaoTao) THEN
            RETURN QUERY SELECT ('ERROR|MaChuongTrinhDaoTao|Mã chương trình đào tạo ''' || p_MaChuongTrinhDaoTao || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;

    UPDATE DuLieuTrungTuyen SET
        SoCCCD = COALESCE(p_SoCCCD, DuLieuTrungTuyen.SoCCCD),
        HoVaTen = COALESCE(p_HoVaTen, DuLieuTrungTuyen.HoVaTen),
        MaTuyenSinh = COALESCE(p_MaTuyenSinh, DuLieuTrungTuyen.MaTuyenSinh),
        MaChuongTrinhDaoTao = COALESCE(p_MaChuongTrinhDaoTao, DuLieuTrungTuyen.MaChuongTrinhDaoTao),
        KhoaDaoTaoTrungTuyen = COALESCE(p_KhoaDaoTaoTrungTuyen, DuLieuTrungTuyen.KhoaDaoTaoTrungTuyen),
        MaDoiTuongTuyenSinh = COALESCE(p_MaDoiTuongTuyenSinh, DuLieuTrungTuyen.MaDoiTuongTuyenSinh),
        MaHinhThucTuyenSinh = COALESCE(p_MaHinhThucTuyenSinh, DuLieuTrungTuyen.MaHinhThucTuyenSinh),
        MaDoiTuongUuTien = COALESCE(p_MaDoiTuongUuTien, DuLieuTrungTuyen.MaDoiTuongUuTien),
        MaKhuVucTuyenSinh = COALESCE(p_MaKhuVucTuyenSinh, DuLieuTrungTuyen.MaKhuVucTuyenSinh),
        TruongTHPT = COALESCE(p_TruongTHPT, DuLieuTrungTuyen.TruongTHPT),
        ToHopMonTrungTuyen = COALESCE(p_ToHopMonTrungTuyen, DuLieuTrungTuyen.ToHopMonTrungTuyen),
        DiemMon1 = COALESCE(p_DiemMon1, DuLieuTrungTuyen.DiemMon1),
        DiemMon2 = COALESCE(p_DiemMon2, DuLieuTrungTuyen.DiemMon2),
        DiemMon3 = COALESCE(p_DiemMon3, DuLieuTrungTuyen.DiemMon3),
        DiemUuTien = COALESCE(p_DiemUuTien, DuLieuTrungTuyen.DiemUuTien),
        TongDiemXetTuyen = COALESCE(p_TongDiemXetTuyen, DuLieuTrungTuyen.TongDiemXetTuyen),
        SoQuyetDinhTrungTuyen = COALESCE(p_SoQuyetDinhTrungTuyen, DuLieuTrungTuyen.SoQuyetDinhTrungTuyen),
        NgayBanHanhQDTrungTuyen = COALESCE(v_NgayBanHanhDate, DuLieuTrungTuyen.NgayBanHanhQDTrungTuyen),
        MaCTDTTotNghiepDaiHoc = COALESCE(p_MaCTDTTotNghiepDaiHoc, DuLieuTrungTuyen.MaCTDTTotNghiepDaiHoc),
        MaNganhTotNghiepDaiHoc = COALESCE(p_MaNganhTotNghiepDaiHoc, DuLieuTrungTuyen.MaNganhTotNghiepDaiHoc),
        MaCTDTTotNghiepThacSi = COALESCE(p_MaCTDTTotNghiepThacSi, DuLieuTrungTuyen.MaCTDTTotNghiepThacSi),
        MaNganhTotNghiepThacSi = COALESCE(p_MaNganhTotNghiepThacSi, DuLieuTrungTuyen.MaNganhTotNghiepThacSi),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE DuLieuTrungTuyen.ID = p_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(20), p_ID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
