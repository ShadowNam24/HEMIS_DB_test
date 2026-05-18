-- =============================================
-- Function: FN_Import_DoanhNghiepKHCN
-- Mô tả: Import doanh nghiệp KHCN
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_DoanhNghiepKHCN(
    p_MaDoanhNghiep VARCHAR(36),
    p_TenDoanhNghiep VARCHAR(255),
    p_MaHinhThuc VARCHAR(50) DEFAULT NULL,
    p_DiaDiemThanhLap VARCHAR(255) DEFAULT NULL,
    p_QuyMoDauTu NUMERIC DEFAULT NULL,
    p_KinhPhiGopVonTuTSTT VARCHAR(200) DEFAULT NULL,
    p_TyLeGopVonCuaCSGDDH NUMERIC DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ID INT;
BEGIN
    IF p_MaDoanhNghiep IS NULL OR TRIM(p_MaDoanhNghiep) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaDoanhNghiep|Mã doanh nghiệp không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_TenDoanhNghiep IS NULL OR TRIM(p_TenDoanhNghiep) = '' THEN
        RETURN QUERY SELECT 'ERROR|TenDoanhNghiep|Tên doanh nghiệp không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_MaHinhThuc IS NOT NULL AND TRIM(p_MaHinhThuc) != '' THEN
        IF NOT EXISTS(SELECT 1 FROM DM_HinhThucDoanhNghiepKHCN WHERE Ma = p_MaHinhThuc) THEN
            RETURN QUERY SELECT 'ERROR|MaHinhThuc|Mã hình thức không tồn tại'::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;

    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM DoanhNghiepKHCN WHERE MaDoanhNghiep = p_MaDoanhNghiep) THEN
        UPDATE DoanhNghiepKHCN SET
            TenDoanhNghiep = p_TenDoanhNghiep,
            MaHinhThuc = p_MaHinhThuc,
            DiaDiemThanhLap = p_DiaDiemThanhLap,
            QuyMoDauTu = p_QuyMoDauTu,
            KinhPhiGopVonTuTSTT = p_KinhPhiGopVonTuTSTT,
            TyLeGopVonCuaCSGDDH = p_TyLeGopVonCuaCSGDDH,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaDoanhNghiep = p_MaDoanhNghiep
        RETURNING ID INTO v_ID;

        RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), v_ID;
    ELSE
        INSERT INTO DoanhNghiepKHCN(
            MaDoanhNghiep, TenDoanhNghiep, MaHinhThuc, DiaDiemThanhLap,
            QuyMoDauTu, KinhPhiGopVonTuTSTT, TyLeGopVonCuaCSGDDH
        ) VALUES (
            p_MaDoanhNghiep, p_TenDoanhNghiep, p_MaHinhThuc, p_DiaDiemThanhLap,
            p_QuyMoDauTu, p_KinhPhiGopVonTuTSTT, p_TyLeGopVonCuaCSGDDH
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
