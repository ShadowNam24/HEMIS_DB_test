-- =============================================
-- Function: FN_Update_ChuongTrinhDaoTao
-- Mô tả: Cập nhật Chương trình đào tạo theo ID
-- PostgreSQL Version
-- =============================================
CREATE OR REPLACE FUNCTION FN_Update_ChuongTrinhDaoTao(
    p_ID INT,
    p_MaNganhDaoTao VARCHAR(20) DEFAULT NULL,
    p_MaChuongTrinhDaoTao VARCHAR(50) DEFAULT NULL,
    p_TenChuongTrinh VARCHAR(500) DEFAULT NULL,
    p_TenChuongTrinhTiengAnh VARCHAR(500) DEFAULT NULL,
    p_NamBatDauTuyenSinh INT DEFAULT NULL,
    p_TenCoSoDaoTaoNuocNgoai VARCHAR(500) DEFAULT NULL,
    p_MaLoaiChuongTrinhDaoTao INT DEFAULT NULL,
    p_MaHinhThucDaoTao VARCHAR(10) DEFAULT NULL,
    p_MaLoaiChuongTrinhLienKetDaoTao INT DEFAULT NULL,
    p_DiaDiemDaoTao VARCHAR(500) DEFAULT NULL,
    p_MaHocCheDaoTao INT DEFAULT NULL,
    p_MaQuocGiaTruSoChinh VARCHAR(10) DEFAULT NULL,
    p_NgayBanHanhChuanDauRa VARCHAR(10) DEFAULT NULL,
    p_MaTrinhDoDaoTao INT DEFAULT NULL,
    p_ThoiGianDaoTaoChuan INT DEFAULT NULL,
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
    v_NgayBanHanh DATE := NULL;
    v_ID INT;
BEGIN
    IF p_ID IS NULL THEN
        RETURN QUERY SELECT 'ERROR|ID|bắt buộc nhập'::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM ChuongTrinhDaoTao WHERE ChuongTrinhDaoTao.ID = p_ID) THEN
        RETURN QUERY SELECT ('ERROR|ID|không tìm thấy ID '||p_ID)::VARCHAR(1000), NULL::INT; RETURN;
    END IF;

    IF p_NgayBanHanhChuanDauRa IS NOT NULL AND TRIM(p_NgayBanHanhChuanDauRa) <> '' THEN
        BEGIN v_NgayBanHanh := TO_DATE(p_NgayBanHanhChuanDauRa, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayBanHanhChuanDauRa|Sai định dạng ngày')::VARCHAR(1000), NULL::INT; RETURN;
        END;
    END IF;

    IF p_MaLoaiChuongTrinhDaoTao IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_LoaiChuongTrinhDaoTao WHERE Ma = p_MaLoaiChuongTrinhDaoTao) THEN
             RETURN QUERY SELECT ('ERROR|MaLoaiChuongTrinhDaoTao|không tìm thấy trong DM: ' || p_MaLoaiChuongTrinhDaoTao)::VARCHAR(1000), NULL::INT; RETURN;
        END IF;
    END IF;

    UPDATE ChuongTrinhDaoTao SET
        MaNganhDaoTao = COALESCE(p_MaNganhDaoTao, MaNganhDaoTao),
        MaChuongTrinhDaoTao = COALESCE(p_MaChuongTrinhDaoTao, MaChuongTrinhDaoTao),
        TenChuongTrinh = COALESCE(p_TenChuongTrinh, TenChuongTrinh),
        TenChuongTrinhTiengAnh = COALESCE(p_TenChuongTrinhTiengAnh, TenChuongTrinhTiengAnh),
        NamBatDauTuyenSinh = COALESCE(p_NamBatDauTuyenSinh, NamBatDauTuyenSinh),
        TenCoSoDaoTaoNuocNgoai = COALESCE(p_TenCoSoDaoTaoNuocNgoai, TenCoSoDaoTaoNuocNgoai),
        MaLoaiChuongTrinhDaoTao = COALESCE(p_MaLoaiChuongTrinhDaoTao, MaLoaiChuongTrinhDaoTao),
        MaHinhThucDaoTao = COALESCE(p_MaHinhThucDaoTao, MaHinhThucDaoTao),
        MaLoaiChuongTrinhLienKetDaoTao = COALESCE(p_MaLoaiChuongTrinhLienKetDaoTao, MaLoaiChuongTrinhLienKetDaoTao),
        DiaDiemDaoTao = COALESCE(p_DiaDiemDaoTao, DiaDiemDaoTao),
        MaHocCheDaoTao = COALESCE(p_MaHocCheDaoTao, MaHocCheDaoTao),
        MaQuocGiaTruSoChinh = COALESCE(p_MaQuocGiaTruSoChinh, MaQuocGiaTruSoChinh),
        NgayBanHanhChuanDauRa = COALESCE(v_NgayBanHanh, NgayBanHanhChuanDauRa),
        MaTrinhDoDaoTao = COALESCE(p_MaTrinhDoDaoTao, MaTrinhDoDaoTao),
        ThoiGianDaoTaoChuan = COALESCE(p_ThoiGianDaoTaoChuan, ThoiGianDaoTaoChuan),
        ChuanDauRa = COALESCE(p_ChuanDauRa, ChuanDauRa),
        MaDonViCapBang = COALESCE(p_MaDonViCapBang, MaDonViCapBang),
        CacLoaiChungChiChapThuan = COALESCE(p_CacLoaiChungChiChapThuan, CacLoaiChungChiChapThuan),
        DonViThucHienChuongTrinh = COALESCE(p_DonViThucHienChuongTrinh, DonViThucHienChuongTrinh),
        MaTrangThaiChuongTrinh = COALESCE(p_MaTrangThaiChuongTrinh, MaTrangThaiChuongTrinh),
        ChuanDauRaNgoaiNgu = COALESCE(p_ChuanDauRaNgoaiNgu, ChuanDauRaNgoaiNgu),
        ChuanDauRaTinHoc = COALESCE(p_ChuanDauRaTinHoc, ChuanDauRaTinHoc),
        HocPhiTaiVietNam = COALESCE(p_HocPhiTaiVietNam, HocPhiTaiVietNam),
        HocPhiTaiNuocNgoai = COALESCE(p_HocPhiTaiNuocNgoai, HocPhiTaiNuocNgoai),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;

    SELECT ID INTO v_ID FROM ChuongTrinhDaoTao WHERE ChuongTrinhDaoTao.ID = p_ID;
    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), v_ID;
EXCEPTION WHEN OTHERS THEN
    RETURN QUERY SELECT ('ERROR|system|'||SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
