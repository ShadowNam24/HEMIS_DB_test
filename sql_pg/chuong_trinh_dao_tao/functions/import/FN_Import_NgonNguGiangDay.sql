-- =============================================
-- Function: FN_Import_NgonNguGiangDay
-- Mô tả: Import / upsert ngon ngữ giảng dạy cho chương trình đào tạo
-- PostgreSQL Version
-- =============================================
CREATE OR REPLACE FUNCTION FN_Import_NgonNguGiangDay(
    p_TenChuongTrinhDaoTao VARCHAR(500),
    p_MaChuongTrinhDaoTao VARCHAR(50),
    p_MaNgonNguGiangDay VARCHAR(10),
    p_MaTrinhDoNgonNguDauVao INT DEFAULT NULL
) RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE 
    v_ID INT; 
    v_ChuongTrinhDaoTaoID INT;
    v_Result VARCHAR(100);
BEGIN
    IF p_TenChuongTrinhDaoTao IS NULL OR TRIM(p_TenChuongTrinhDaoTao) = '' THEN 
        RETURN QUERY SELECT 'ERROR|TenChuongTrinhDaoTao|bắt buộc nhập'::VARCHAR(1000), NULL::INT; 
        RETURN; 
    END IF;

    IF p_MaChuongTrinhDaoTao IS NULL OR TRIM(p_MaChuongTrinhDaoTao) = '' THEN 
        RETURN QUERY SELECT 'ERROR|MaChuongTrinhDaoTao|bắt buộc nhập'::VARCHAR(1000), NULL::INT; 
        RETURN; 
    END IF;

    IF p_MaNgonNguGiangDay IS NULL OR TRIM(p_MaNgonNguGiangDay) = '' THEN 
        RETURN QUERY SELECT 'ERROR|MaNgonNguGiangDay|bắt buộc nhập'::VARCHAR(1000), NULL::INT; 
        RETURN; 
    END IF;

    SELECT ID INTO v_ChuongTrinhDaoTaoID FROM ChuongTrinhDaoTao WHERE MaChuongTrinhDaoTao = p_MaChuongTrinhDaoTao;
    IF v_ChuongTrinhDaoTaoID IS NULL THEN 
        RETURN QUERY SELECT ('ERROR|MaChuongTrinhDaoTao|không tìm thấy: ' || p_MaChuongTrinhDaoTao)::VARCHAR(1000), NULL::INT; 
        RETURN; 
    END IF;

    IF NOT EXISTS (SELECT 1 FROM DM_NgoaiNgu WHERE Ma = p_MaNgonNguGiangDay) THEN
        RETURN QUERY SELECT ('ERROR|MaNgonNguGiangDay|không tìm thấy trong DM: ' || p_MaNgonNguGiangDay)::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_MaTrinhDoNgonNguDauVao IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_KhungNangLucNgoaiNgu WHERE Ma = p_MaTrinhDoNgonNguDauVao) THEN
        RETURN QUERY SELECT ('ERROR|MaTrinhDoNgonNguDauVao|không tìm thấy trong DM: ' || p_MaTrinhDoNgonNguDauVao)::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF EXISTS (SELECT 1 FROM NgonNguGiangDay WHERE ChuongTrinhDaoTaoID = v_ChuongTrinhDaoTaoID AND MaNgonNguGiangDay = p_MaNgonNguGiangDay) THEN
        UPDATE NgonNguGiangDay SET
            MaTrinhDoNgonNguDauVao = p_MaTrinhDoNgonNguDauVao,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE ChuongTrinhDaoTaoID = v_ChuongTrinhDaoTaoID AND MaNgonNguGiangDay = p_MaNgonNguGiangDay;
            SELECT NgonNguGiangDay.ID INTO v_ID FROM NgonNguGiangDay WHERE NgonNguGiangDay.ChuongTrinhDaoTaoID = v_ChuongTrinhDaoTaoID AND NgonNguGiangDay.MaNgonNguGiangDay = p_MaNgonNguGiangDay;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO NgonNguGiangDay (ChuongTrinhDaoTaoID, MaNgonNguGiangDay, MaTrinhDoNgonNguDauVao)
        VALUES (v_ChuongTrinhDaoTaoID, p_MaNgonNguGiangDay, p_MaTrinhDoNgonNguDauVao)
            RETURNING NgonNguGiangDay.ID INTO v_ID;
        v_Result := 'INSERTED';
    END IF;
    RETURN QUERY SELECT v_Result, v_ID;
EXCEPTION 
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
