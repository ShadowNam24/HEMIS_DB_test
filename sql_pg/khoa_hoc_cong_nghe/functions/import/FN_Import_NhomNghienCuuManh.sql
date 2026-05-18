-- =============================================
-- Function: FN_Import_NhomNghienCuuManh
-- Mô tả: Import nhóm nghiên cứu mạnh
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_NhomNghienCuuManh(
    p_MaNhomNghienCuuManh VARCHAR(36),
    p_TenNhomNghienCuuManh VARCHAR(255),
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
    IF p_MaNhomNghienCuuManh IS NULL OR TRIM(p_MaNhomNghienCuuManh) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaNhomNghienCuuManh|Mã nhóm không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_TenNhomNghienCuuManh IS NULL OR TRIM(p_TenNhomNghienCuuManh) = '' THEN
        RETURN QUERY SELECT 'ERROR|TenNhomNghienCuuManh|Tên nhóm không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_NgayThangNamQuyetDinh IS NOT NULL AND TRIM(p_NgayThangNamQuyetDinh) != '' THEN
        BEGIN
            v_Ngay := TO_DATE(TRIM(p_NgayThangNamQuyetDinh), 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT 'ERROR|NgayThangNamQuyetDinh|Định dạng ngày không hợp lệ. Vui lòng nhập DD/MM/YYYY'::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    IF EXISTS (SELECT 1 FROM NhomNghienCuuManh WHERE MaNhomNghienCuuManh = p_MaNhomNghienCuuManh) THEN
        UPDATE NhomNghienCuuManh SET
            TenNhomNghienCuuManh = p_TenNhomNghienCuuManh,
            SoQuyetDinhThanhLap = p_SoQuyetDinhThanhLap,
            ToChucBanHanh = p_ToChucBanHanh,
            NgayThangNamQuyetDinh = v_Ngay,
            CacNhiemVuKHCN = p_CacNhiemVuKHCN,
            TomTatKetQua = p_TomTatKetQua,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaNhomNghienCuuManh = p_MaNhomNghienCuuManh
        RETURNING ID INTO v_ID;

        RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), v_ID;
    ELSE
        INSERT INTO NhomNghienCuuManh(
            MaNhomNghienCuuManh, TenNhomNghienCuuManh, SoQuyetDinhThanhLap, ToChucBanHanh, NgayThangNamQuyetDinh,
            CacNhiemVuKHCN, TomTatKetQua
        ) VALUES (
            p_MaNhomNghienCuuManh, p_TenNhomNghienCuuManh, p_SoQuyetDinhThanhLap, p_ToChucBanHanh, v_Ngay,
            p_CacNhiemVuKHCN, p_TomTatKetQua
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
