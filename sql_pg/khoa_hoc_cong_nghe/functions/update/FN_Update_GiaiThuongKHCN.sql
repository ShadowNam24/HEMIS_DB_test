-- =============================================
-- Function: FN_Update_GiaiThuongKHCN
-- Mô tả: Cập nhật giải thưởng KHCN theo mã giải thưởng
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_GiaiThuongKHCN(
    p_ID INT,
    p_MaGiaiThuong VARCHAR(36) DEFAULT NULL,
    p_MaLoaiGiaiThuong VARCHAR(50) DEFAULT NULL,
    p_MaMucGiaiThuong VARCHAR(50) DEFAULT NULL,
    p_CoQuanToChuc VARCHAR(255) DEFAULT NULL,
    p_CoQuanBanHanhQuyetDinh VARCHAR(255) DEFAULT NULL,
    p_TenDeTaiCongTrinh VARCHAR(255) DEFAULT NULL,
    p_TenDonViDuocTraoGiai VARCHAR(255) DEFAULT NULL,
    p_QuyetDinhCapBangKhen VARCHAR(255) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ID INT;
BEGIN
    IF NOT EXISTS(SELECT 1 FROM GiaiThuongKHCN WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    UPDATE GiaiThuongKHCN SET
        MaGiaiThuong = COALESCE(p_MaGiaiThuong, MaGiaiThuong),
        MaLoaiGiaiThuong = COALESCE(p_MaLoaiGiaiThuong, MaLoaiGiaiThuong),
        MaMucGiaiThuong = COALESCE(p_MaMucGiaiThuong, MaMucGiaiThuong),
        CoQuanToChuc = COALESCE(p_CoQuanToChuc, CoQuanToChuc),
        CoQuanBanHanhQuyetDinh = COALESCE(p_CoQuanBanHanhQuyetDinh, CoQuanBanHanhQuyetDinh),
        TenDeTaiCongTrinh = COALESCE(p_TenDeTaiCongTrinh, TenDeTaiCongTrinh),
        TenDonViDuocTraoGiai = COALESCE(p_TenDonViDuocTraoGiai, TenDonViDuocTraoGiai),
        QuyetDinhCapBangKhen = COALESCE(p_QuyetDinhCapBangKhen, QuyetDinhCapBangKhen),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID
    RETURNING ID INTO v_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), v_ID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
