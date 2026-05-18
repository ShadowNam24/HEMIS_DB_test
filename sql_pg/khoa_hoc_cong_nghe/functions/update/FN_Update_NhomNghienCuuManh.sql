-- =============================================
-- Function: FN_Update_NhomNghienCuuManh
-- Mô tả: Cập nhật nhóm nghiên cứu mạnh theo mã nhóm nghiên cứu mạnh
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_NhomNghienCuuManh(
    p_ID INT,
    p_MaNhomNghienCuuManh VARCHAR(36) DEFAULT NULL,
    p_TenNhomNghienCuuManh VARCHAR(255) DEFAULT NULL,
    p_SoQuyetDinhThanhLap VARCHAR(50) DEFAULT NULL,
    p_ToChucBanHanh VARCHAR(255) DEFAULT NULL,
    p_NgayThangNamQuyetDinh VARCHAR(10) DEFAULT NULL,
    p_CacNhiemVuKHCN VARCHAR(500) DEFAULT NULL,
    p_TomTatKetQua VARCHAR(500) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ID INT;
    v_Ngay DATE;
BEGIN
    IF NOT EXISTS(SELECT 1 FROM NhomNghienCuuManh WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_NgayThangNamQuyetDinh IS NOT NULL AND TRIM(p_NgayThangNamQuyetDinh) != '' THEN
        v_Ngay := TO_DATE(TRIM(p_NgayThangNamQuyetDinh), 'DD/MM/YYYY');
    END IF;

    UPDATE NhomNghienCuuManh SET
        MaNhomNghienCuuManh = COALESCE(p_MaNhomNghienCuuManh, MaNhomNghienCuuManh),
        TenNhomNghienCuuManh = COALESCE(p_TenNhomNghienCuuManh, TenNhomNghienCuuManh),
        SoQuyetDinhThanhLap = COALESCE(p_SoQuyetDinhThanhLap, SoQuyetDinhThanhLap),
        ToChucBanHanh = COALESCE(p_ToChucBanHanh, ToChucBanHanh),
        NgayThangNamQuyetDinh = COALESCE(v_Ngay, NgayThangNamQuyetDinh),
        CacNhiemVuKHCN = COALESCE(p_CacNhiemVuKHCN, CacNhiemVuKHCN),
        TomTatKetQua = COALESCE(p_TomTatKetQua, TomTatKetQua),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID
    RETURNING ID INTO v_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), v_ID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
