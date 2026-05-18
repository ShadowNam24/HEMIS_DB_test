-- =============================================
-- Function: FN_Import_ChuongTrinhDaoTao
-- Mô tả: Import / upsert Chương trình đào tạo
-- PostgreSQL Version
-- =============================================
CREATE OR REPLACE FUNCTION FN_Import_ChuongTrinhDaoTao(
    p_MaNganhDaoTao VARCHAR(20),
    p_MaChuongTrinhDaoTao VARCHAR(50),
    p_TenChuongTrinh VARCHAR(500),
    p_NamBatDauTuyenSinh INT,
    p_MaLoaiChuongTrinhDaoTao INT,
    p_MaHinhThucDaoTao VARCHAR(10),
    p_MaHocCheDaoTao INT,
    p_NgayBanHanhChuanDauRa VARCHAR(10),
    p_MaTrinhDoDaoTao INT,
    p_ThoiGianDaoTaoChuan INT,
    p_TenChuongTrinhTiengAnh VARCHAR(500) DEFAULT NULL,
    p_TenCoSoDaoTaoNuocNgoai VARCHAR(500) DEFAULT NULL,
    p_MaLoaiChuongTrinhLienKetDaoTao INT DEFAULT NULL,
    p_DiaDiemDaoTao VARCHAR(500) DEFAULT NULL,
    p_MaQuocGiaTruSoChinh VARCHAR(10) DEFAULT NULL,
    p_ChuanDauRa TEXT DEFAULT NULL,
    p_MaDonViCapBang INT DEFAULT NULL,
    p_CacLoaiChungChiChapThuan VARCHAR(500) DEFAULT NULL,
    p_DonViThucHienChuongTrinh VARCHAR(500) DEFAULT NULL,
    p_MaTrangThaiChuongTrinh INT DEFAULT NULL,
    p_ChuanDauRaNgoaiNgu TEXT DEFAULT NULL,
    p_ChuanDauRaTinHoc TEXT DEFAULT NULL,
    p_HocPhiTaiVietNam NUMERIC DEFAULT NULL,
    p_HocPhiTaiNuocNgoai NUMERIC DEFAULT NULL
) RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ID INT;
    v_NgayBanHanh DATE;
    v_Result VARCHAR(100);
BEGIN
    IF p_MaNganhDaoTao IS NULL OR TRIM(p_MaNganhDaoTao) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaNganhDaoTao|bắt buộc nhập'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_MaChuongTrinhDaoTao IS NULL OR TRIM(p_MaChuongTrinhDaoTao) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaChuongTrinhDaoTao|bắt buộc nhập'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_TenChuongTrinh IS NULL OR TRIM(p_TenChuongTrinh) = '' THEN
        RETURN QUERY SELECT 'ERROR|TenChuongTrinh|bắt buộc nhập'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_NamBatDauTuyenSinh IS NULL THEN
        RETURN QUERY SELECT 'ERROR|NamBatDauTuyenSinh|bắt buộc nhập'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_MaLoaiChuongTrinhDaoTao IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaLoaiChuongTrinhDaoTao|bắt buộc nhập'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_MaHinhThucDaoTao IS NULL OR TRIM(p_MaHinhThucDaoTao) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaHinhThucDaoTao|bắt buộc nhập'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_MaHocCheDaoTao IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaHocCheDaoTao|bắt buộc nhập'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_NgayBanHanhChuanDauRa IS NULL OR TRIM(p_NgayBanHanhChuanDauRa) = '' THEN
        RETURN QUERY SELECT 'ERROR|NgayBanHanhChuanDauRa|bắt buộc nhập'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_MaTrinhDoDaoTao IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaTrinhDoDaoTao|bắt buộc nhập'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_ThoiGianDaoTaoChuan IS NULL THEN
        RETURN QUERY SELECT 'ERROR|ThoiGianDaoTaoChuan|bắt buộc nhập'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- FK checks (basic existence checks)
    IF NOT EXISTS (SELECT 1 FROM DM_NganhDaoTao WHERE Ma = p_MaNganhDaoTao) THEN
        RETURN QUERY SELECT ('ERROR|MaNganhDaoTao|không tìm thấy trong DM: ' || p_MaNganhDaoTao)::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM DM_LoaiChuongTrinhDaoTao WHERE Ma = p_MaLoaiChuongTrinhDaoTao) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiChuongTrinhDaoTao|không tìm thấy trong DM: ' || p_MaLoaiChuongTrinhDaoTao)::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    BEGIN
        v_NgayBanHanh := TO_DATE(p_NgayBanHanhChuanDauRa, 'DD/MM/YYYY');
    EXCEPTION WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|NgayBanHanhChuanDauRa|Sai định dạng ngày: ' || p_NgayBanHanhChuanDauRa)::VARCHAR(1000), NULL::INT;
        RETURN;
    END;

    IF EXISTS (SELECT 1 FROM ChuongTrinhDaoTao WHERE MaChuongTrinhDaoTao = p_MaChuongTrinhDaoTao) THEN
        UPDATE ChuongTrinhDaoTao SET
            MaNganhDaoTao = p_MaNganhDaoTao,
            TenChuongTrinh = p_TenChuongTrinh,
            TenChuongTrinhTiengAnh = p_TenChuongTrinhTiengAnh,
            NamBatDauTuyenSinh = p_NamBatDauTuyenSinh,
            TenCoSoDaoTaoNuocNgoai = p_TenCoSoDaoTaoNuocNgoai,
            MaLoaiChuongTrinhDaoTao = p_MaLoaiChuongTrinhDaoTao,
            MaHinhThucDaoTao = p_MaHinhThucDaoTao,
            MaLoaiChuongTrinhLienKetDaoTao = p_MaLoaiChuongTrinhLienKetDaoTao,
            DiaDiemDaoTao = p_DiaDiemDaoTao,
            MaHocCheDaoTao = p_MaHocCheDaoTao,
            MaQuocGiaTruSoChinh = p_MaQuocGiaTruSoChinh,
            NgayBanHanhChuanDauRa = v_NgayBanHanh,
            MaTrinhDoDaoTao = p_MaTrinhDoDaoTao,
            ThoiGianDaoTaoChuan = p_ThoiGianDaoTaoChuan,
            ChuanDauRa = p_ChuanDauRa,
            MaDonViCapBang = p_MaDonViCapBang,
            CacLoaiChungChiChapThuan = p_CacLoaiChungChiChapThuan,
            DonViThucHienChuongTrinh = p_DonViThucHienChuongTrinh,
            MaTrangThaiChuongTrinh = p_MaTrangThaiChuongTrinh,
            ChuanDauRaNgoaiNgu = p_ChuanDauRaNgoaiNgu,
            ChuanDauRaTinHoc = p_ChuanDauRaTinHoc,
            HocPhiTaiVietNam = p_HocPhiTaiVietNam,
            HocPhiTaiNuocNgoai = p_HocPhiTaiNuocNgoai,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaChuongTrinhDaoTao = p_MaChuongTrinhDaoTao;
        SELECT ChuongTrinhDaoTao.ID INTO v_ID FROM ChuongTrinhDaoTao WHERE MaChuongTrinhDaoTao = p_MaChuongTrinhDaoTao;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO ChuongTrinhDaoTao (
            MaNganhDaoTao, MaChuongTrinhDaoTao, TenChuongTrinh, TenChuongTrinhTiengAnh,
            NamBatDauTuyenSinh, TenCoSoDaoTaoNuocNgoai, MaLoaiChuongTrinhDaoTao, MaHinhThucDaoTao,
            MaLoaiChuongTrinhLienKetDaoTao, DiaDiemDaoTao, MaHocCheDaoTao, MaQuocGiaTruSoChinh,
            NgayBanHanhChuanDauRa, MaTrinhDoDaoTao, ThoiGianDaoTaoChuan, ChuanDauRa,
            MaDonViCapBang, CacLoaiChungChiChapThuan, DonViThucHienChuongTrinh, MaTrangThaiChuongTrinh,
            ChuanDauRaNgoaiNgu, ChuanDauRaTinHoc, HocPhiTaiVietNam, HocPhiTaiNuocNgoai
        ) VALUES (
            p_MaNganhDaoTao, p_MaChuongTrinhDaoTao, p_TenChuongTrinh, p_TenChuongTrinhTiengAnh,
            p_NamBatDauTuyenSinh, p_TenCoSoDaoTaoNuocNgoai, p_MaLoaiChuongTrinhDaoTao, p_MaHinhThucDaoTao,
            p_MaLoaiChuongTrinhLienKetDaoTao, p_DiaDiemDaoTao, p_MaHocCheDaoTao, p_MaQuocGiaTruSoChinh,
            v_NgayBanHanh, p_MaTrinhDoDaoTao, p_ThoiGianDaoTaoChuan, p_ChuanDauRa,
            p_MaDonViCapBang, p_CacLoaiChungChiChapThuan, p_DonViThucHienChuongTrinh, p_MaTrangThaiChuongTrinh,
            p_ChuanDauRaNgoaiNgu, p_ChuanDauRaTinHoc, p_HocPhiTaiVietNam, p_HocPhiTaiNuocNgoai
        ) RETURNING ID INTO v_ID;
        v_Result := 'INSERTED';
    END IF;

    RETURN QUERY SELECT v_Result, v_ID;
EXCEPTION
    WHEN unique_violation THEN
        RETURN QUERY SELECT ('ERROR|unique_violation|' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
