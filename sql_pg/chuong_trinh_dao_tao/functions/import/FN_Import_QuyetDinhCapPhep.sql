-- =============================================
-- Function: FN_Import_QuyetDinhCapPhep
-- Mô tả: Import / upsert quyết định cấp phép cho chương trình đào tạo
-- PostgreSQL Version
-- =============================================
CREATE OR REPLACE FUNCTION FN_Import_QuyetDinhCapPhep(
    p_TenChuongTrinhDaoTao VARCHAR(500),
    p_MaChuongTrinhDaoTao VARCHAR(50),
    p_MaLoaiQuyetDinh VARCHAR(2),
    p_MaHinhThucDaoTao VARCHAR(10),
    p_SoQuyetDinh VARCHAR(100) DEFAULT NULL,
    p_NgayBanHanhQuyetDinh VARCHAR(10) DEFAULT NULL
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

    IF p_MaLoaiQuyetDinh IS NULL OR TRIM(p_MaLoaiQuyetDinh) = '' THEN 
        RETURN QUERY SELECT 'ERROR|MaLoaiQuyetDinh|bắt buộc nhập'::VARCHAR(1000), NULL::INT; 
        RETURN; 
    END IF;

    IF p_MaHinhThucDaoTao IS NULL OR TRIM(p_MaHinhThucDaoTao) = '' THEN 
        RETURN QUERY SELECT 'ERROR|MaHinhThucDaoTao|bắt buộc nhập'::VARCHAR(1000), NULL::INT; 
        RETURN; 
    END IF;

    IF p_NgayBanHanhQuyetDinh IS NOT NULL AND TRIM(p_NgayBanHanhQuyetDinh) <> '' THEN
        BEGIN 
            v_Ngay := TO_DATE(p_NgayBanHanhQuyetDinh, 'DD/MM/YYYY'); 
        EXCEPTION WHEN OTHERS THEN 
            RETURN QUERY SELECT ('ERROR|NgayBanHanhQuyetDinh|Sai định dạng ngày: ' || p_NgayBanHanhQuyetDinh)::VARCHAR(1000), NULL::INT; 
            RETURN; 
        END;
    END IF;

    SELECT ID INTO v_ChuongTrinhDaoTaoID FROM ChuongTrinhDaoTao WHERE MaChuongTrinhDaoTao = p_MaChuongTrinhDaoTao;
    IF v_ChuongTrinhDaoTaoID IS NULL THEN 
        RETURN QUERY SELECT ('ERROR|MaChuongTrinhDaoTao|không tìm thấy: ' || p_MaChuongTrinhDaoTao)::VARCHAR(1000), NULL::INT; 
        RETURN; 
    END IF;

    INSERT INTO QuyetDinhCapPhep (ChuongTrinhDaoTaoID, MaLoaiQuyetDinh, SoQuyetDinh, NgayBanHanhQuyetDinh, MaHinhThucDaoTao)
    VALUES (v_ChuongTrinhDaoTaoID, p_MaLoaiQuyetDinh, p_SoQuyetDinh, v_Ngay, p_MaHinhThucDaoTao)
    RETURNING ID INTO v_ID;
    v_Result := 'INSERTED';
    RETURN QUERY SELECT v_Result, v_ID;
EXCEPTION 
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
