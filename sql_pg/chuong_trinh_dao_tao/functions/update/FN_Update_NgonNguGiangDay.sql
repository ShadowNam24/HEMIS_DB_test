-- =============================================
-- Function: FN_Update_NgonNguGiangDay
-- Mô tả: Cập nhật ngôn ngữ giảng dạy theo ID
-- PostgreSQL Version
-- =============================================
CREATE OR REPLACE FUNCTION FN_Update_NgonNguGiangDay(
    p_ID INT,
    p_ChuongTrinhDaoTaoID INT DEFAULT NULL,
    p_MaNgonNguGiangDay VARCHAR(10) DEFAULT NULL,
    p_MaTrinhDoNgonNguDauVao INT DEFAULT NULL
) RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE v_ID INT;
BEGIN
    IF p_ID IS NULL THEN RETURN QUERY SELECT 'ERROR|ID|bắt buộc nhập'::VARCHAR(1000), NULL::INT; RETURN; END IF;
    IF NOT EXISTS (SELECT 1 FROM NgonNguGiangDay WHERE NgonNguGiangDay.ID = p_ID) THEN RETURN QUERY SELECT ('ERROR|ID|không tìm thấy ID '||p_ID)::VARCHAR(1000), NULL::INT; RETURN; END IF;
    UPDATE NgonNguGiangDay SET
        ChuongTrinhDaoTaoID = COALESCE(p_ChuongTrinhDaoTaoID, ChuongTrinhDaoTaoID),
        MaNgonNguGiangDay = COALESCE(p_MaNgonNguGiangDay, MaNgonNguGiangDay),
        MaTrinhDoNgonNguDauVao = COALESCE(p_MaTrinhDoNgonNguDauVao, MaTrinhDoNgonNguDauVao),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;
    SELECT ID INTO v_ID FROM NgonNguGiangDay WHERE NgonNguGiangDay.ID = p_ID;
    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), v_ID;
EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|'||SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
