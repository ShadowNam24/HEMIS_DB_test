-- =============================================
-- Function: FN_Update_QuyetDinhCapPhep
-- Mô tả: Cập nhật Quyết định cấp phép theo ID
-- PostgreSQL Version
-- =============================================
CREATE OR REPLACE FUNCTION FN_Update_QuyetDinhCapPhep(
    p_ID INT,
    p_ChuongTrinhDaoTaoID INT DEFAULT NULL,
    p_MaLoaiQuyetDinh VARCHAR(2) DEFAULT NULL,
    p_SoQuyetDinh VARCHAR(100) DEFAULT NULL,
    p_NgayBanHanhQuyetDinh VARCHAR(10) DEFAULT NULL,
    p_MaHinhThucDaoTao VARCHAR(10) DEFAULT NULL
) RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE v_Ngay DATE; v_ID INT;
BEGIN
    IF p_ID IS NULL THEN RETURN QUERY SELECT 'ERROR|ID|bắt buộc nhập'::VARCHAR(1000), NULL::INT; RETURN; END IF;
    IF NOT EXISTS (SELECT 1 FROM QuyetDinhCapPhep WHERE QuyetDinhCapPhep.ID = p_ID) THEN RETURN QUERY SELECT ('ERROR|ID|không tìm thấy ID '||p_ID)::VARCHAR(1000), NULL::INT; RETURN; END IF;
    IF p_NgayBanHanhQuyetDinh IS NOT NULL AND TRIM(p_NgayBanHanhQuyetDinh) <> '' THEN
        BEGIN v_Ngay := TO_DATE(p_NgayBanHanhQuyetDinh, 'DD/MM/YYYY'); EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|NgayBanHanhQuyetDinh|Sai định dạng ngày')::VARCHAR(1000), NULL::INT; RETURN; END;
    END IF;
    UPDATE QuyetDinhCapPhep SET
        ChuongTrinhDaoTaoID = COALESCE(p_ChuongTrinhDaoTaoID, ChuongTrinhDaoTaoID),
        MaLoaiQuyetDinh = COALESCE(p_MaLoaiQuyetDinh, MaLoaiQuyetDinh),
        SoQuyetDinh = COALESCE(p_SoQuyetDinh, SoQuyetDinh),
        NgayBanHanhQuyetDinh = COALESCE(v_Ngay, NgayBanHanhQuyetDinh),
        MaHinhThucDaoTao = COALESCE(p_MaHinhThucDaoTao, MaHinhThucDaoTao),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;
    SELECT ID INTO v_ID FROM QuyetDinhCapPhep WHERE QuyetDinhCapPhep.ID = p_ID;
    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), v_ID;
EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|'||SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
