-- =============================================
-- Function: FN_Update_ChuyenGiaoCongNgheVaDaoTao
-- Mô tả: Cập nhật chuyển giao công nghệ và đào tạo theo mã số hợp đồng
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_ChuyenGiaoCongNgheVaDaoTao(
    p_ID INT,
    p_MaSoHopDong VARCHAR(36) DEFAULT NULL,
    p_MaNhiemVuKHCN VARCHAR(36) DEFAULT NULL,
    p_Ten VARCHAR(255) DEFAULT NULL,
    p_TenDuAn VARCHAR(255) DEFAULT NULL,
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
    IF NOT EXISTS (SELECT 1 FROM ChuyenGiaoCongNgheVaDaoTao WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    UPDATE ChuyenGiaoCongNgheVaDaoTao SET
        MaSoHopDong = COALESCE(p_MaSoHopDong, MaSoHopDong),
        MaNhiemVuKHCN = COALESCE(p_MaNhiemVuKHCN, MaNhiemVuKHCN),
        Ten = COALESCE(p_Ten, Ten),
        TenDuAn = COALESCE(p_TenDuAn, TenDuAn),
        TomTat = COALESCE(p_TomTat, TomTat),
        TongChiPhiThucHien = COALESCE(p_TongChiPhiThucHien, TongChiPhiThucHien),
        TongThoiGianThucHien = COALESCE(p_TongThoiGianThucHien, TongThoiGianThucHien),
        GiaTriHopDong = COALESCE(p_GiaTriHopDong, GiaTriHopDong),
        MaHinhThucChuyenGiao = COALESCE(p_MaHinhThucChuyenGiao, MaHinhThucChuyenGiao),
        PhuongThucChuyenGiao = COALESCE(p_PhuongThucChuyenGiao, PhuongThucChuyenGiao),
        ChuSoHuu = COALESCE(p_ChuSoHuu, ChuSoHuu),
        DonViChuTri = COALESCE(p_DonViChuTri, DonViChuTri),
        DonViPhoiHop = COALESCE(p_DonViPhoiHop, DonViPhoiHop),
        DonViNhanChuyenGiao = COALESCE(p_DonViNhanChuyenGiao, DonViNhanChuyenGiao),
        MaNganhKinhTe = COALESCE(p_MaNganhKinhTe, MaNganhKinhTe),
        MaTrangThaiHopDong = COALESCE(p_MaTrangThaiHopDong, MaTrangThaiHopDong),
        MaLinhVucNghienCuu = COALESCE(p_MaLinhVucNghienCuu, MaLinhVucNghienCuu),
        SoNguoiDuocDaoTao = COALESCE(p_SoNguoiDuocDaoTao, SoNguoiDuocDaoTao),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID
    RETURNING ID INTO v_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), v_ID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
