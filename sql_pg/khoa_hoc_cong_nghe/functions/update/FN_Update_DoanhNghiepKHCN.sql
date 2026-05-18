-- =============================================
-- Function: FN_Update_DoanhNghiepKHCN
-- Mô tả: Cập nhật doanh nghiệp KHCN theo mã doanh nghiệp
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_DoanhNghiepKHCN(
    p_ID INT,
    p_MaDoanhNghiep VARCHAR(36) DEFAULT NULL,
    p_TenDoanhNghiep VARCHAR(255) DEFAULT NULL,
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
    IF NOT EXISTS(SELECT 1 FROM DoanhNghiepKHCN WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    UPDATE DoanhNghiepKHCN SET
        MaDoanhNghiep = COALESCE(p_MaDoanhNghiep, MaDoanhNghiep),
        TenDoanhNghiep = COALESCE(p_TenDoanhNghiep, TenDoanhNghiep),
        MaHinhThuc = COALESCE(p_MaHinhThuc, MaHinhThuc),
        DiaDiemThanhLap = COALESCE(p_DiaDiemThanhLap, DiaDiemThanhLap),
        QuyMoDauTu = COALESCE(p_QuyMoDauTu, QuyMoDauTu),
        KinhPhiGopVonTuTSTT = COALESCE(p_KinhPhiGopVonTuTSTT, KinhPhiGopVonTuTSTT),
        TyLeGopVonCuaCSGDDH = COALESCE(p_TyLeGopVonCuaCSGDDH, TyLeGopVonCuaCSGDDH),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID
    RETURNING ID INTO v_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), v_ID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
