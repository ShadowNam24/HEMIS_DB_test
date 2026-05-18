-- =============================================
-- Function: FN_Import_NamApDung
-- Mô tả: Import / upsert năm áp dụng cho chương trình đào tạo
-- PostgreSQL Version
-- =============================================
CREATE OR REPLACE FUNCTION FN_Import_NamApDung(
    p_TenChuongTrinhDaoTao VARCHAR(500),
    p_MaChuongTrinhDaoTao VARCHAR(50),
    p_MaChuongTrinhNamApDung VARCHAR(50),
    p_NamApDung INT,
    p_SoTinChiToiThieuTotNghiep INT DEFAULT NULL,
    p_TongHocPhiToanKhoa NUMERIC DEFAULT NULL,
    p_ChiTieuTuyenSinhHangNam INT DEFAULT NULL
) RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE 
    v_ID INT; 
    v_Result VARCHAR(100);
    v_ChuongTrinhDaoTaoID INT;
    v_TenChuongTrinh VARCHAR(500);
BEGIN
    IF p_TenChuongTrinhDaoTao IS NULL OR TRIM(p_TenChuongTrinhDaoTao) = '' THEN 
        RETURN QUERY SELECT 'ERROR|TenChuongTrinhDaoTao|bắt buộc nhập'::VARCHAR(1000), NULL::INT; 
        RETURN; 
    END IF;
    
    IF p_MaChuongTrinhDaoTao IS NULL OR TRIM(p_MaChuongTrinhDaoTao) = '' THEN 
        RETURN QUERY SELECT 'ERROR|MaChuongTrinhDaoTao|bắt buộc nhập'::VARCHAR(1000), NULL::INT; 
        RETURN; 
    END IF;
    
    IF p_MaChuongTrinhNamApDung IS NULL OR TRIM(p_MaChuongTrinhNamApDung) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaChuongTrinhNamApDung|bắt buộc nhập'::VARCHAR(1000), NULL::INT; 
        RETURN;
    END IF;
    
    IF p_NamApDung IS NULL THEN 
        RETURN QUERY SELECT 'ERROR|NamApDung|bắt buộc nhập'::VARCHAR(1000), NULL::INT; 
        RETURN; 
    END IF;

    SELECT ctdt.ID, ctdt.TenChuongTrinh INTO v_ChuongTrinhDaoTaoID, v_TenChuongTrinh
    FROM ChuongTrinhDaoTao ctdt 
    WHERE ctdt.MaChuongTrinhDaoTao = p_MaChuongTrinhDaoTao;
    
    IF v_ChuongTrinhDaoTaoID IS NULL THEN
        RETURN QUERY SELECT ('ERROR|MaChuongTrinhDaoTao|không tìm thấy: ' || p_MaChuongTrinhDaoTao)::VARCHAR(1000), NULL::INT; 
        RETURN;
    END IF;

    IF v_TenChuongTrinh <> p_TenChuongTrinhDaoTao THEN
         RETURN QUERY SELECT ('ERROR|TenChuongTrinhDaoTao|Tên chương trình không khớp với mã: ' || p_MaChuongTrinhDaoTao)::VARCHAR(1000), NULL::INT; 
         RETURN;
    END IF;

    IF EXISTS (SELECT 1 FROM NamApDung WHERE MaChuongTrinhNamApDung = p_MaChuongTrinhNamApDung) THEN
        UPDATE NamApDung SET
            ChuongTrinhDaoTaoID = v_ChuongTrinhDaoTaoID,
            SoTinChiToiThieuTotNghiep = p_SoTinChiToiThieuTotNghiep,
            TongHocPhiToanKhoa = p_TongHocPhiToanKhoa,
            NamApDung = p_NamApDung,
            ChiTieuTuyenSinhHangNam = p_ChiTieuTuyenSinhHangNam,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaChuongTrinhNamApDung = p_MaChuongTrinhNamApDung;
        SELECT nad.ID INTO v_ID FROM NamApDung nad WHERE nad.MaChuongTrinhNamApDung = p_MaChuongTrinhNamApDung;
        v_Result := 'UPDATED';
    ELSIF EXISTS (SELECT 1 FROM NamApDung WHERE ChuongTrinhDaoTaoID = v_ChuongTrinhDaoTaoID AND NamApDung = p_NamApDung) THEN
        UPDATE NamApDung SET
            MaChuongTrinhNamApDung = p_MaChuongTrinhNamApDung,
            SoTinChiToiThieuTotNghiep = p_SoTinChiToiThieuTotNghiep,
            TongHocPhiToanKhoa = p_TongHocPhiToanKhoa,
            ChiTieuTuyenSinhHangNam = p_ChiTieuTuyenSinhHangNam,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE ChuongTrinhDaoTaoID = v_ChuongTrinhDaoTaoID AND NamApDung = p_NamApDung;
        SELECT nad.ID INTO v_ID FROM NamApDung nad WHERE nad.ChuongTrinhDaoTaoID = v_ChuongTrinhDaoTaoID AND nad.NamApDung = p_NamApDung;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO NamApDung (ChuongTrinhDaoTaoID, MaChuongTrinhNamApDung, SoTinChiToiThieuTotNghiep, TongHocPhiToanKhoa, NamApDung, ChiTieuTuyenSinhHangNam)
        VALUES (v_ChuongTrinhDaoTaoID, p_MaChuongTrinhNamApDung, p_SoTinChiToiThieuTotNghiep, p_TongHocPhiToanKhoa, p_NamApDung, p_ChiTieuTuyenSinhHangNam)
        RETURNING NamApDung.ID INTO v_ID;
        v_Result := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_Result, v_ID;
EXCEPTION 
    WHEN unique_violation THEN 
        RETURN QUERY SELECT ('ERROR|unique_violation|' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN 
        RETURN QUERY SELECT ('ERROR|foreign_key|' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN 
        RETURN QUERY SELECT ('ERROR|system|' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
