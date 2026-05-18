-- =============================================
-- Function: FN_Update_NamApDung
-- Mô tả: Cập nhật năm áp dụng theo ID
-- PostgreSQL Version
-- =============================================
CREATE OR REPLACE FUNCTION FN_Update_NamApDung(
    p_ID INT,
    p_ChuongTrinhDaoTaoID INT DEFAULT NULL,
    p_MaChuongTrinhNamApDung VARCHAR(50) DEFAULT NULL,
    p_SoTinChiToiThieuTotNghiep INT DEFAULT NULL,
    p_TongHocPhiToanKhoa NUMERIC DEFAULT NULL,
    p_NamApDung INT DEFAULT NULL,
    p_ChiTieuTuyenSinhHangNam INT DEFAULT NULL
) RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE v_ID INT;
BEGIN
    IF p_ID IS NULL THEN RETURN QUERY SELECT 'ERROR|ID|bắt buộc nhập'::VARCHAR(1000), NULL::INT; RETURN; END IF;
    IF NOT EXISTS (SELECT 1 FROM NamApDung WHERE NamApDung.ID = p_ID) THEN RETURN QUERY SELECT ('ERROR|ID|không tìm thấy ID '||p_ID)::VARCHAR(1000), NULL::INT; RETURN; END IF;
    UPDATE NamApDung SET
        ChuongTrinhDaoTaoID = COALESCE(p_ChuongTrinhDaoTaoID, ChuongTrinhDaoTaoID),
        MaChuongTrinhNamApDung = COALESCE(p_MaChuongTrinhNamApDung, MaChuongTrinhNamApDung),
        SoTinChiToiThieuTotNghiep = COALESCE(p_SoTinChiToiThieuTotNghiep, SoTinChiToiThieuTotNghiep),
        TongHocPhiToanKhoa = COALESCE(p_TongHocPhiToanKhoa, TongHocPhiToanKhoa),
        NamApDung = COALESCE(p_NamApDung, NamApDung),
        ChiTieuTuyenSinhHangNam = COALESCE(p_ChiTieuTuyenSinhHangNam, ChiTieuTuyenSinhHangNam),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;
    SELECT ID INTO v_ID FROM NamApDung WHERE NamApDung.ID = p_ID;
    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), v_ID;
EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|'||SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
