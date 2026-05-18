-- =============================================
-- Function: FN_Import_ThongTinKiemDinh
-- Mô tả: Import / upsert thông tin kiểm định cho chương trình đào tạo
-- PostgreSQL Version
-- =============================================
CREATE OR REPLACE FUNCTION FN_Import_ThongTinKiemDinh(
    p_TenChuongTrinhDaoTao VARCHAR(500),
    p_MaChuongTrinhDaoTao VARCHAR(50),
    p_MaToChucKiemDinh VARCHAR(50),
    p_MaKetQuaKiemDinh VARCHAR(2),
    p_SoQuyetDinh VARCHAR(100) DEFAULT NULL,
    p_NgayCapChungNhanKiemDinh VARCHAR(10) DEFAULT NULL,
    p_ThoiHanKiemDinh VARCHAR(10) DEFAULT NULL
) RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE 
    v_ID INT; 
    v_ChuongTrinhDaoTaoID INT;
    v_NgayCap DATE; 
    v_ThoiHan DATE; 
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

    IF p_MaToChucKiemDinh IS NULL OR TRIM(p_MaToChucKiemDinh) = '' THEN 
        RETURN QUERY SELECT 'ERROR|MaToChucKiemDinh|bắt buộc nhập'::VARCHAR(1000), NULL::INT; 
        RETURN; 
    END IF;

    IF p_MaKetQuaKiemDinh IS NULL OR TRIM(p_MaKetQuaKiemDinh) = '' THEN 
        RETURN QUERY SELECT 'ERROR|MaKetQuaKiemDinh|bắt buộc nhập'::VARCHAR(1000), NULL::INT; 
        RETURN; 
    END IF;

    IF p_NgayCapChungNhanKiemDinh IS NOT NULL AND TRIM(p_NgayCapChungNhanKiemDinh) <> '' THEN
        BEGIN 
            v_NgayCap := TO_DATE(p_NgayCapChungNhanKiemDinh, 'DD/MM/YYYY'); 
        EXCEPTION WHEN OTHERS THEN 
            RETURN QUERY SELECT ('ERROR|NgayCapChungNhanKiemDinh|Sai định dạng ngày: ' || p_NgayCapChungNhanKiemDinh)::VARCHAR(1000), NULL::INT; 
            RETURN; 
        END;
    END IF;
    IF p_ThoiHanKiemDinh IS NOT NULL AND TRIM(p_ThoiHanKiemDinh) <> '' THEN
        BEGIN 
            v_ThoiHan := TO_DATE(p_ThoiHanKiemDinh, 'DD/MM/YYYY'); 
        EXCEPTION WHEN OTHERS THEN 
            RETURN QUERY SELECT ('ERROR|ThoiHanKiemDinh|Sai định dạng ngày: ' || p_ThoiHanKiemDinh)::VARCHAR(1000), NULL::INT; 
            RETURN; 
        END;
    END IF;

    SELECT ID INTO v_ChuongTrinhDaoTaoID FROM ChuongTrinhDaoTao WHERE MaChuongTrinhDaoTao = p_MaChuongTrinhDaoTao;
    IF v_ChuongTrinhDaoTaoID IS NULL THEN 
        RETURN QUERY SELECT ('ERROR|MaChuongTrinhDaoTao|không tìm thấy: ' || p_MaChuongTrinhDaoTao)::VARCHAR(1000), NULL::INT; 
        RETURN; 
    END IF;

    IF EXISTS (SELECT 1 FROM ThongTinKiemDinh_CTDT WHERE ChuongTrinhDaoTaoID = v_ChuongTrinhDaoTaoID AND MaToChucKiemDinh = p_MaToChucKiemDinh) THEN
        UPDATE ThongTinKiemDinh_CTDT SET
            MaKetQuaKiemDinh = p_MaKetQuaKiemDinh,
            SoQuyetDinh = p_SoQuyetDinh,
            NgayCapChungNhanKiemDinh = v_NgayCap,
            ThoiHanKiemDinh = v_ThoiHan,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE ChuongTrinhDaoTaoID = v_ChuongTrinhDaoTaoID AND MaToChucKiemDinh = p_MaToChucKiemDinh;
        SELECT ID INTO v_ID FROM ThongTinKiemDinh_CTDT WHERE ChuongTrinhDaoTaoID = v_ChuongTrinhDaoTaoID AND MaToChucKiemDinh = p_MaToChucKiemDinh;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO ThongTinKiemDinh_CTDT (ChuongTrinhDaoTaoID, MaToChucKiemDinh, MaKetQuaKiemDinh, SoQuyetDinh, NgayCapChungNhanKiemDinh, ThoiHanKiemDinh)
        VALUES (v_ChuongTrinhDaoTaoID, p_MaToChucKiemDinh, p_MaKetQuaKiemDinh, p_SoQuyetDinh, v_NgayCap, v_ThoiHan)
        RETURNING ID INTO v_ID;
        v_Result := 'INSERTED';
    END IF;
    RETURN QUERY SELECT v_Result, v_ID;
EXCEPTION 
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
