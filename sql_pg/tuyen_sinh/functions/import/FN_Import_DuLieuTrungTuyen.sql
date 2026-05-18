-- =============================================
-- Function: FN_Import_DuLieuTrungTuyen
-- Mô tả: Import dữ liệu trúng tuyển
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_DuLieuTrungTuyen(
    p_SoCCCD VARCHAR(20),
    p_HoVaTen VARCHAR(200),
    p_MaTuyenSinh VARCHAR(50),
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
    v_ID INT;
    v_NgayBanHanhDate DATE := NULL;
    v_ExportResult VARCHAR(20);
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_SoCCCD IS NULL OR TRIM(p_SoCCCD) = '' THEN
        RETURN QUERY SELECT 'ERROR|SoCCCD|Số CCCD không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_HoVaTen IS NULL OR TRIM(p_HoVaTen) = '' THEN
        RETURN QUERY SELECT 'ERROR|HoVaTen|Họ và tên không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_MaTuyenSinh IS NULL OR TRIM(p_MaTuyenSinh) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaTuyenSinh|Mã tuyển sinh không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- ===== VALIDATE FK =====
    IF p_MaDoiTuongTuyenSinh IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_DoiTuongDauVao WHERE Ma = p_MaDoiTuongTuyenSinh) THEN
            RETURN QUERY SELECT ('ERROR|MaDoiTuongTuyenSinh|Mã đối tượng tuyển sinh ' || p_MaDoiTuongTuyenSinh || ' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;

    IF p_MaHinhThucTuyenSinh IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_HinhThucTuyenSinh WHERE Ma = p_MaHinhThucTuyenSinh) THEN
            RETURN QUERY SELECT ('ERROR|MaHinhThucTuyenSinh|Mã hình thức tuyển sinh ' || p_MaHinhThucTuyenSinh || ' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;

    IF p_MaDoiTuongUuTien IS NOT NULL AND TRIM(p_MaDoiTuongUuTien) != '' THEN
        IF NOT EXISTS (SELECT 1 FROM DM_DoiTuongUuTien WHERE Ma = p_MaDoiTuongUuTien) THEN
            RETURN QUERY SELECT ('ERROR|MaDoiTuongUuTien|Mã đối tượng ưu tiên ''' || p_MaDoiTuongUuTien || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;

    IF p_MaKhuVucTuyenSinh IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_KhuVucTuyenSinh WHERE Ma = p_MaKhuVucTuyenSinh) THEN
            RETURN QUERY SELECT ('ERROR|MaKhuVucTuyenSinh|Mã khu vực tuyển sinh ' || p_MaKhuVucTuyenSinh || ' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;

    IF p_MaChuongTrinhDaoTao IS NOT NULL AND TRIM(p_MaChuongTrinhDaoTao) != '' THEN
        IF NOT EXISTS (SELECT 1 FROM ChuongTrinhDaoTao WHERE MaChuongTrinhDaoTao = p_MaChuongTrinhDaoTao) THEN
            RETURN QUERY SELECT ('ERROR|MaChuongTrinhDaoTao|Mã chương trình đào tạo ''' || p_MaChuongTrinhDaoTao || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;

    -- ===== SAFE DATE CONVERSION =====
    IF p_NgayBanHanhQDTrungTuyen IS NOT NULL AND TRIM(p_NgayBanHanhQDTrungTuyen) != '' THEN
        BEGIN
            v_NgayBanHanhDate := TO_DATE(p_NgayBanHanhQDTrungTuyen, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayBanHanhQDTrungTuyen|Định dạng ngày không hợp lệ: ''' || p_NgayBanHanhQDTrungTuyen || '''. Yêu cầu: dd/MM/yyyy')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM DuLieuTrungTuyen WHERE MaTuyenSinh = p_MaTuyenSinh) THEN
        UPDATE DuLieuTrungTuyen SET
            SoCCCD = p_SoCCCD,
            HoVaTen = p_HoVaTen,
            MaChuongTrinhDaoTao = p_MaChuongTrinhDaoTao,
            KhoaDaoTaoTrungTuyen = p_KhoaDaoTaoTrungTuyen,
            MaDoiTuongTuyenSinh = p_MaDoiTuongTuyenSinh,
            MaHinhThucTuyenSinh = p_MaHinhThucTuyenSinh,
            MaDoiTuongUuTien = p_MaDoiTuongUuTien,
            MaKhuVucTuyenSinh = p_MaKhuVucTuyenSinh,
            TruongTHPT = p_TruongTHPT,
            ToHopMonTrungTuyen = p_ToHopMonTrungTuyen,
            DiemMon1 = p_DiemMon1,
            DiemMon2 = p_DiemMon2,
            DiemMon3 = p_DiemMon3,
            DiemUuTien = p_DiemUuTien,
            TongDiemXetTuyen = p_TongDiemXetTuyen,
            SoQuyetDinhTrungTuyen = p_SoQuyetDinhTrungTuyen,
            NgayBanHanhQDTrungTuyen = v_NgayBanHanhDate,
            MaCTDTTotNghiepDaiHoc = p_MaCTDTTotNghiepDaiHoc,
            MaNganhTotNghiepDaiHoc = p_MaNganhTotNghiepDaiHoc,
            MaCTDTTotNghiepThacSi = p_MaCTDTTotNghiepThacSi,
            MaNganhTotNghiepThacSi = p_MaNganhTotNghiepThacSi,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaTuyenSinh = p_MaTuyenSinh;
        
        SELECT DuLieuTrungTuyen.ID INTO v_ID FROM DuLieuTrungTuyen WHERE MaTuyenSinh = p_MaTuyenSinh;
        v_ExportResult := 'UPDATED';
    ELSE
        INSERT INTO DuLieuTrungTuyen (
            SoCCCD, HoVaTen, MaTuyenSinh, MaChuongTrinhDaoTao, KhoaDaoTaoTrungTuyen,
            MaDoiTuongTuyenSinh, MaHinhThucTuyenSinh, MaDoiTuongUuTien, MaKhuVucTuyenSinh,
            TruongTHPT, ToHopMonTrungTuyen, DiemMon1, DiemMon2, DiemMon3,
            DiemUuTien, TongDiemXetTuyen, SoQuyetDinhTrungTuyen, NgayBanHanhQDTrungTuyen,
            MaCTDTTotNghiepDaiHoc, MaNganhTotNghiepDaiHoc, MaCTDTTotNghiepThacSi, MaNganhTotNghiepThacSi
        ) VALUES (
            p_SoCCCD, p_HoVaTen, p_MaTuyenSinh, p_MaChuongTrinhDaoTao, p_KhoaDaoTaoTrungTuyen,
            p_MaDoiTuongTuyenSinh, p_MaHinhThucTuyenSinh, p_MaDoiTuongUuTien, p_MaKhuVucTuyenSinh,
            p_TruongTHPT, p_ToHopMonTrungTuyen, p_DiemMon1, p_DiemMon2, p_DiemMon3,
            p_DiemUuTien, p_TongDiemXetTuyen, p_SoQuyetDinhTrungTuyen, v_NgayBanHanhDate,
            p_MaCTDTTotNghiepDaiHoc, p_MaNganhTotNghiepDaiHoc, p_MaCTDTTotNghiepThacSi, p_MaNganhTotNghiepThacSi
        )
        RETURNING DuLieuTrungTuyen.ID INTO v_ID;
        v_ExportResult := 'INSERTED';
    END IF;

    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_ID;
EXCEPTION
    WHEN unique_violation THEN
        RETURN QUERY SELECT ('ERROR|unique_violation|Số CCCD "' || p_SoCCCD || '" đã tồn tại cho một mã tuyển sinh khác')::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
