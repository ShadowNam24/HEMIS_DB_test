-- =============================================
-- Function: FN_Update_TapChiKhoaHoc
-- Mô tả: Cập nhật tạp chí khoa học theo mã tạp chí
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_TapChiKhoaHoc(
    p_ID INT,
    p_MaTapChi VARCHAR(36) DEFAULT NULL,
    p_TenTapChiTiengViet VARCHAR(255) DEFAULT NULL,
    p_TenTapChiTiengAnh VARCHAR(255) DEFAULT NULL,
    p_MaChuanISSN VARCHAR(50) DEFAULT NULL,
    p_MaLinhVucXuatBan INT DEFAULT NULL,
    p_MaXepLoaiTapChi VARCHAR(50) DEFAULT NULL,
    p_SoBaiBaoNam INT DEFAULT NULL,
    p_NamPhatHanh INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ID INT;
BEGIN
    IF NOT EXISTS(SELECT 1 FROM TapChiKhoaHoc WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    UPDATE TapChiKhoaHoc SET
        MaTapChi = COALESCE(p_MaTapChi, MaTapChi),
        TenTapChiTiengViet = COALESCE(p_TenTapChiTiengViet, TenTapChiTiengViet),
        TenTapChiTiengAnh = COALESCE(p_TenTapChiTiengAnh, TenTapChiTiengAnh),
        MaChuanISSN = COALESCE(p_MaChuanISSN, MaChuanISSN),
        MaLinhVucXuatBan = COALESCE(p_MaLinhVucXuatBan, MaLinhVucXuatBan),
        MaXepLoaiTapChi = COALESCE(p_MaXepLoaiTapChi, MaXepLoaiTapChi),
        SoBaiBaoNam = COALESCE(p_SoBaiBaoNam, SoBaiBaoNam),
        NamPhatHanh = COALESCE(p_NamPhatHanh, NamPhatHanh),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID
    RETURNING ID INTO v_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), v_ID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
