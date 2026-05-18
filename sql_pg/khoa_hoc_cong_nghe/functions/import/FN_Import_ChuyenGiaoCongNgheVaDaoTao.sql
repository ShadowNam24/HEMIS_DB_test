-- =============================================
-- Function: FN_Import_ChuyenGiaoCongNgheVaDaoTao
-- Mô tả: Import chuyển giao công nghệ và đào tạo
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_ChuyenGiaoCongNgheVaDaoTao(
    p_MaSoHopDong VARCHAR(36),
    p_Ten VARCHAR(255),
    p_TenDuAn VARCHAR(255),
    p_MaNhiemVuKHCN VARCHAR(36) DEFAULT NULL,
    p_TomTat TEXT DEFAULT NULL,
    p_TongChiPhiThucHien NUMERIC DEFAULT NULL,
    p_TongThoiGianThucHien INT DEFAULT NULL,
    p_GiaTriHopDong NUMERIC DEFAULT NULL,
    p_MaHinhThucChuyenGiao VARCHAR(50) DEFAULT NULL,
    p_PhuongThucChuyenGiao VARCHAR(255) DEFAULT NULL,
    p_ChuSoHuu VARCHAR(255) DEFAULT NULL,
    p_DonViChuTri VARCHAR(255) DEFAULT NULL,
    p_DonViPhoiHop VARCHAR(255) DEFAULT NULL,
    p_DonViNhanChuyenGiao VARCHAR(255) DEFAULT NULL,
    p_MaNganhKinhTe VARCHAR(50) DEFAULT NULL,
    p_MaTrangThaiHopDong VARCHAR(50) DEFAULT NULL,
    p_MaLinhVucNghienCuu INT DEFAULT NULL,
    p_SoNguoiDuocDaoTao INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ID INT;
BEGIN
    IF p_MaSoHopDong IS NULL OR TRIM(p_MaSoHopDong) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaSoHopDong|Mã hợp đồng không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_Ten IS NULL OR TRIM(p_Ten) = '' OR p_TenDuAn IS NULL OR TRIM(p_TenDuAn) = '' THEN
        RETURN QUERY SELECT 'ERROR|Required|Thiếu tham số bắt buộc'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_MaNhiemVuKHCN IS NOT NULL AND TRIM(p_MaNhiemVuKHCN) != '' THEN
        IF NOT EXISTS(SELECT 1 FROM NhiemVuKHCN WHERE MaNhiemVu = p_MaNhiemVuKHCN) THEN
            RETURN QUERY SELECT 'ERROR|MaNhiemVuKHCN|Mã nhiệm vụ không tồn tại'::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    IF p_MaHinhThucChuyenGiao IS NOT NULL AND TRIM(p_MaHinhThucChuyenGiao) != '' THEN
        IF NOT EXISTS(SELECT 1 FROM DM_HinhThucChuyenGiaoCongNghe WHERE Ma = p_MaHinhThucChuyenGiao) THEN
            RETURN QUERY SELECT 'ERROR|MaHinhThucChuyenGiao|Mã hình thức không tồn tại'::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    IF p_MaNganhKinhTe IS NOT NULL AND TRIM(p_MaNganhKinhTe) != '' THEN
        IF NOT EXISTS(SELECT 1 FROM DM_NganhKinhTe WHERE Ma = p_MaNganhKinhTe) THEN
            RETURN QUERY SELECT 'ERROR|MaNganhKinhTe|Mã ngành kinh tế không tồn tại'::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    IF p_MaTrangThaiHopDong IS NOT NULL AND TRIM(p_MaTrangThaiHopDong) != '' THEN
        IF NOT EXISTS(SELECT 1 FROM DM_TrangThaiHopDong WHERE Ma = p_MaTrangThaiHopDong) THEN
            RETURN QUERY SELECT 'ERROR|MaTrangThaiHopDong|Mã trạng thái không tồn tại'::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    IF p_MaLinhVucNghienCuu IS NOT NULL AND NOT EXISTS(SELECT 1 FROM DM_LinhVucNghienCuu WHERE Ma = p_MaLinhVucNghienCuu) THEN
        RETURN QUERY SELECT 'ERROR|MaLinhVucNghienCuu|Mã lĩnh vực không tồn tại'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM ChuyenGiaoCongNgheVaDaoTao WHERE MaSoHopDong = p_MaSoHopDong) THEN
        UPDATE ChuyenGiaoCongNgheVaDaoTao SET
            MaNhiemVuKHCN = p_MaNhiemVuKHCN,
            Ten = p_Ten,
            TenDuAn = p_TenDuAn,
            TomTat = p_TomTat,
            TongChiPhiThucHien = p_TongChiPhiThucHien,
            TongThoiGianThucHien = p_TongThoiGianThucHien,
            GiaTriHopDong = p_GiaTriHopDong,
            MaHinhThucChuyenGiao = p_MaHinhThucChuyenGiao,
            PhuongThucChuyenGiao = p_PhuongThucChuyenGiao,
            ChuSoHuu = p_ChuSoHuu,
            DonViChuTri = p_DonViChuTri,
            DonViPhoiHop = p_DonViPhoiHop,
            DonViNhanChuyenGiao = p_DonViNhanChuyenGiao,
            MaNganhKinhTe = p_MaNganhKinhTe,
            MaTrangThaiHopDong = p_MaTrangThaiHopDong,
            MaLinhVucNghienCuu = p_MaLinhVucNghienCuu,
            SoNguoiDuocDaoTao = p_SoNguoiDuocDaoTao,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaSoHopDong = p_MaSoHopDong
        RETURNING ID INTO v_ID;

        RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), v_ID;
    ELSE
        INSERT INTO ChuyenGiaoCongNgheVaDaoTao(
            MaSoHopDong, MaNhiemVuKHCN, Ten, TenDuAn, TomTat,
            TongChiPhiThucHien, TongThoiGianThucHien, GiaTriHopDong,
            MaHinhThucChuyenGiao, PhuongThucChuyenGiao,
            ChuSoHuu, DonViChuTri, DonViPhoiHop, DonViNhanChuyenGiao,
            MaNganhKinhTe, MaTrangThaiHopDong, MaLinhVucNghienCuu, SoNguoiDuocDaoTao
        ) VALUES (
            p_MaSoHopDong, p_MaNhiemVuKHCN, p_Ten, p_TenDuAn, p_TomTat,
            p_TongChiPhiThucHien, p_TongThoiGianThucHien, p_GiaTriHopDong,
            p_MaHinhThucChuyenGiao, p_PhuongThucChuyenGiao,
            p_ChuSoHuu, p_DonViChuTri, p_DonViPhoiHop, p_DonViNhanChuyenGiao,
            p_MaNganhKinhTe, p_MaTrangThaiHopDong, p_MaLinhVucNghienCuu, p_SoNguoiDuocDaoTao
        ) RETURNING ID INTO v_ID;

        RETURN QUERY SELECT 'INSERTED'::VARCHAR(1000), v_ID;
    END IF;
EXCEPTION
    WHEN unique_violation THEN
        RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
