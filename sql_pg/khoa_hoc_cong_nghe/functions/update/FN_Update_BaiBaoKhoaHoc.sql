-- =============================================
-- Function: FN_Update_BaiBaoKhoaHoc
-- Mô tả: Cập nhật bài báo khoa học theo mã bài báo
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_BaiBaoKhoaHoc(
    p_ID INT,
    p_MaBaiBao VARCHAR(36) DEFAULT NULL,
    p_TenBaiBao VARCHAR(500) DEFAULT NULL,
    p_MaPhanLoaiBaiBao VARCHAR(50) DEFAULT NULL,
    p_NamCongBo INT DEFAULT NULL,
    p_MaNhiemVuKHCN VARCHAR(36) DEFAULT NULL,
    p_TenTapChi VARCHAR(500) DEFAULT NULL,
    p_GhiChuDuongDan VARCHAR(500) DEFAULT NULL,
    p_MaTapChiTrongNuoc VARCHAR(50) DEFAULT NULL,
    p_MaTapChiQuocTe VARCHAR(50) DEFAULT NULL,
    p_MaXepHangQ VARCHAR(50) DEFAULT NULL,
    p_TapSo INT DEFAULT NULL,
    p_Trang INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ID INT;
BEGIN
    -- Check record exists
    IF NOT EXISTS(SELECT 1 FROM BaiBaoKhoaHoc WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    UPDATE BaiBaoKhoaHoc SET
        MaBaiBao = COALESCE(p_MaBaiBao, MaBaiBao),
        TenBaiBao = COALESCE(p_TenBaiBao, TenBaiBao),
        MaPhanLoaiBaiBao = COALESCE(p_MaPhanLoaiBaiBao, MaPhanLoaiBaiBao),
        NamCongBo = COALESCE(p_NamCongBo, NamCongBo),
        MaNhiemVuKHCN = COALESCE(p_MaNhiemVuKHCN, MaNhiemVuKHCN),
        TenTapChi = COALESCE(p_TenTapChi, TenTapChi),
        GhiChuDuongDan = COALESCE(p_GhiChuDuongDan, GhiChuDuongDan),
        MaTapChiTrongNuoc = COALESCE(p_MaTapChiTrongNuoc, MaTapChiTrongNuoc),
        MaTapChiQuocTe = COALESCE(p_MaTapChiQuocTe, MaTapChiQuocTe),
        MaXepHangQ = COALESCE(p_MaXepHangQ, MaXepHangQ),
        TapSo = COALESCE(p_TapSo, TapSo),
        Trang = COALESCE(p_Trang, Trang),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID
    RETURNING ID INTO v_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), v_ID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
