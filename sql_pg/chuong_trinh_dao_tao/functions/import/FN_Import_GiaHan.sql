-- =============================================
-- Function: FN_Import_GiaHan
-- Mô tả: Import / upsert gia hạn cho chương trình đào tạo
-- PostgreSQL Version
-- =============================================
CREATE OR REPLACE FUNCTION FN_Import_GiaHan(
    p_TenChuongTrinhDaoTao VARCHAR(500),
    p_MaChuongTrinhDaoTao VARCHAR(50),
    p_SoQuyetDinhGiaHan VARCHAR(100),
    p_NgayBanHanhVanBanGiaHan VARCHAR(10),
    p_GiaHanLanThu INT DEFAULT NULL
) RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE 
    v_ID INT; 
    v_ChuongTrinhDaoTaoID INT;
    v_Ngay DATE; 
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

    IF p_SoQuyetDinhGiaHan IS NULL OR TRIM(p_SoQuyetDinhGiaHan) = '' THEN 
        RETURN QUERY SELECT 'ERROR|SoQuyetDinhGiaHan|bắt buộc nhập'::VARCHAR(1000), NULL::INT; 
        RETURN; 
    END IF;

    IF p_NgayBanHanhVanBanGiaHan IS NULL OR TRIM(p_NgayBanHanhVanBanGiaHan) = '' THEN 
        RETURN QUERY SELECT 'ERROR|NgayBanHanhVanBanGiaHan|bắt buộc nhập'::VARCHAR(1000), NULL::INT; 
        RETURN; 
    END IF;

    BEGIN 
        v_Ngay := TO_DATE(p_NgayBanHanhVanBanGiaHan, 'DD/MM/YYYY'); 
    EXCEPTION WHEN OTHERS THEN 
        RETURN QUERY SELECT ('ERROR|NgayBanHanhVanBanGiaHan|Sai định dạng ngày: ' || p_NgayBanHanhVanBanGiaHan)::VARCHAR(1000), NULL::INT; 
        RETURN; 
    END;

    SELECT ID INTO v_ChuongTrinhDaoTaoID FROM ChuongTrinhDaoTao WHERE MaChuongTrinhDaoTao = p_MaChuongTrinhDaoTao;
    
    IF v_ChuongTrinhDaoTaoID IS NULL THEN 
        RETURN QUERY SELECT ('ERROR|MaChuongTrinhDaoTao|không tìm thấy: ' || p_MaChuongTrinhDaoTao)::VARCHAR(1000), NULL::INT; 
        RETURN; 
    END IF;

    INSERT INTO GiaHan (ChuongTrinhDaoTaoID, SoQuyetDinhGiaHan, NgayBanHanhVanBanGiaHan, GiaHanLanThu)
    VALUES (v_ChuongTrinhDaoTaoID, p_SoQuyetDinhGiaHan, v_Ngay, p_GiaHanLanThu)
    RETURNING ID INTO v_ID;
    v_Result := 'INSERTED';
    RETURN QUERY SELECT v_Result, v_ID;
EXCEPTION 
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
