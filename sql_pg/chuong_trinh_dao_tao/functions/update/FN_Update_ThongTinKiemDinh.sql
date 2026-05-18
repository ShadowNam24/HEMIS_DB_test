-- =============================================
-- Function: FN_Update_ThongTinKiemDinh
-- Mô tả: Cập nhật Thông tin kiểm định theo ID
-- PostgreSQL Version
-- =============================================
CREATE OR REPLACE FUNCTION FN_Update_ThongTinKiemDinh(
    p_ID INT,
    p_ChuongTrinhDaoTaoID INT DEFAULT NULL,
    p_MaToChucKiemDinh VARCHAR(50) DEFAULT NULL,
    p_MaKetQuaKiemDinh VARCHAR(2) DEFAULT NULL,
    p_SoQuyetDinh VARCHAR(100) DEFAULT NULL,
    p_NgayCapChungNhanKiemDinh VARCHAR(10) DEFAULT NULL,
    p_ThoiHanKiemDinh VARCHAR(10) DEFAULT NULL
) RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE v_NgayCap DATE; v_ThoiHan DATE; v_ID INT;
BEGIN
    IF p_ID IS NULL THEN RETURN QUERY SELECT 'ERROR|ID|bắt buộc nhập'::VARCHAR(1000), NULL::INT; RETURN; END IF;
    IF NOT EXISTS (SELECT 1 FROM ThongTinKiemDinh_CTDT WHERE ThongTinKiemDinh_CTDT.ID = p_ID) THEN RETURN QUERY SELECT ('ERROR|ID|không tìm thấy ID '||p_ID)::VARCHAR(1000), NULL::INT; RETURN; END IF;
    IF p_NgayCapChungNhanKiemDinh IS NOT NULL AND TRIM(p_NgayCapChungNhanKiemDinh) <> '' THEN
        BEGIN v_NgayCap := TO_DATE(p_NgayCapChungNhanKiemDinh, 'DD/MM/YYYY'); EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|NgayCapChungNhanKiemDinh|Sai định dạng ngày')::VARCHAR(1000), NULL::INT; RETURN; END;
    END IF;
    IF p_ThoiHanKiemDinh IS NOT NULL AND TRIM(p_ThoiHanKiemDinh) <> '' THEN
        BEGIN v_ThoiHan := TO_DATE(p_ThoiHanKiemDinh, 'DD/MM/YYYY'); EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|ThoiHanKiemDinh|Sai định dạng ngày')::VARCHAR(1000), NULL::INT; RETURN; END;
    END IF;
    UPDATE ThongTinKiemDinh_CTDT SET
        ChuongTrinhDaoTaoID = COALESCE(p_ChuongTrinhDaoTaoID, ChuongTrinhDaoTaoID),
        MaToChucKiemDinh = COALESCE(p_MaToChucKiemDinh, MaToChucKiemDinh),
        MaKetQuaKiemDinh = COALESCE(p_MaKetQuaKiemDinh, MaKetQuaKiemDinh),
        SoQuyetDinh = COALESCE(p_SoQuyetDinh, SoQuyetDinh),
        NgayCapChungNhanKiemDinh = COALESCE(v_NgayCap, NgayCapChungNhanKiemDinh),
        ThoiHanKiemDinh = COALESCE(v_ThoiHan, ThoiHanKiemDinh),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;
    SELECT ID INTO v_ID FROM ThongTinKiemDinh_CTDT WHERE ThongTinKiemDinh_CTDT.ID = p_ID;
    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), v_ID;
EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|'||SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
