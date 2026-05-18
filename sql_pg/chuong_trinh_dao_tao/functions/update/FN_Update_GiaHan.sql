-- =============================================
-- Function: FN_Update_GiaHan
-- Mô tả: Cập nhật gia hạn theo ID
-- PostgreSQL Version
-- =============================================
CREATE OR REPLACE FUNCTION FN_Update_GiaHan(
    p_ID INT,
    p_ChuongTrinhDaoTaoID INT DEFAULT NULL,
    p_SoQuyetDinhGiaHan VARCHAR(100) DEFAULT NULL,
    p_NgayBanHanhVanBanGiaHan VARCHAR(10) DEFAULT NULL,
    p_GiaHanLanThu INT DEFAULT NULL
) RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE v_Ngay DATE; v_ID INT;
BEGIN
    IF p_ID IS NULL THEN RETURN QUERY SELECT 'ERROR|ID|bắt buộc nhập'::VARCHAR(1000), NULL::INT; RETURN; END IF;
    IF NOT EXISTS (SELECT 1 FROM GiaHan WHERE GiaHan.ID = p_ID) THEN RETURN QUERY SELECT ('ERROR|ID|không tìm thấy ID '||p_ID)::VARCHAR(1000), NULL::INT; RETURN; END IF;
    IF p_NgayBanHanhVanBanGiaHan IS NOT NULL AND TRIM(p_NgayBanHanhVanBanGiaHan) <> '' THEN
        BEGIN v_Ngay := TO_DATE(p_NgayBanHanhVanBanGiaHan, 'DD/MM/YYYY'); EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|NgayBanHanhVanBanGiaHan|Sai định dạng ngày')::VARCHAR(1000), NULL::INT; RETURN; END;
    END IF;
    UPDATE GiaHan SET
        ChuongTrinhDaoTaoID = COALESCE(p_ChuongTrinhDaoTaoID, ChuongTrinhDaoTaoID),
        SoQuyetDinhGiaHan = COALESCE(p_SoQuyetDinhGiaHan, SoQuyetDinhGiaHan),
        NgayBanHanhVanBanGiaHan = COALESCE(v_Ngay, NgayBanHanhVanBanGiaHan),
        GiaHanLanThu = COALESCE(p_GiaHanLanThu, GiaHanLanThu),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;
    SELECT ID INTO v_ID FROM GiaHan WHERE GiaHan.ID = p_ID;
    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), v_ID;
EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|'||SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
