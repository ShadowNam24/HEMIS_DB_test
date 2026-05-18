-- =============================================
-- Function: FN_Import_DoiTuongChinhSachCanBo
-- Mô tả: Import đối tượng chính sách
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_DoiTuongChinhSachCanBo(
    p_HoVaTen VARCHAR(200),
    p_SoCCCD VARCHAR(20),
    p_MaDoiTuongChinhSach INT,
    p_TuNgay VARCHAR(10),
    p_DenNgay VARCHAR(10) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_CanBoID INT;
    v_HoVaTenDB VARCHAR(200);
    v_TuNgayDate DATE;
    v_DenNgayDate DATE := NULL;
    v_ExportResult VARCHAR(20);
    v_DoiTuongChinhSachCanBoID INT;
BEGIN
    IF p_SoCCCD IS NULL OR TRIM(p_SoCCCD) = '' THEN
        RETURN QUERY SELECT 'ERROR|SoCCCD|Số CCCD không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    SELECT ID, Ho || ' ' || Ten INTO v_CanBoID, v_HoVaTenDB FROM CanBo WHERE SoCCCD = p_SoCCCD;
    IF v_CanBoID IS NULL THEN
        RETURN QUERY SELECT 'ERROR|SoCCCD|Không tìm thấy cán bộ'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_HoVaTen IS NOT NULL AND v_HoVaTenDB != p_HoVaTen THEN
        RETURN QUERY SELECT 'ERROR|HoVaTen|Họ tên không khớp!'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    BEGIN v_TuNgayDate := TO_DATE(p_TuNgay, 'DD/MM/YYYY');
    EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT 'ERROR|TuNgay|Định dạng không hợp lệ'::VARCHAR(1000), NULL::INT; RETURN; END;
    
    IF p_DenNgay IS NOT NULL AND TRIM(p_DenNgay) != '' THEN
        BEGIN v_DenNgayDate := TO_DATE(p_DenNgay, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT 'ERROR|DenNgay|Định dạng không hợp lệ'::VARCHAR(1000), NULL::INT; RETURN; END;
    END IF;
    
    IF EXISTS (SELECT 1 FROM DoiTuongChinhSachCanBo WHERE CanBoID = v_CanBoID AND MaDoiTuongChinhSach = p_MaDoiTuongChinhSach) THEN
        UPDATE DoiTuongChinhSachCanBo SET
            TuNgay = v_TuNgayDate, DenNgay = v_DenNgayDate, UpdatedAt = CURRENT_TIMESTAMP
        WHERE CanBoID = v_CanBoID AND MaDoiTuongChinhSach = p_MaDoiTuongChinhSach;
        
        SELECT ID INTO v_DoiTuongChinhSachCanBoID FROM DoiTuongChinhSachCanBo WHERE CanBoID = v_CanBoID AND MaDoiTuongChinhSach = p_MaDoiTuongChinhSach;
        v_ExportResult := 'UPDATED';
    ELSE
        INSERT INTO DoiTuongChinhSachCanBo (CanBoID, MaDoiTuongChinhSach, TuNgay, DenNgay)
        VALUES (v_CanBoID, p_MaDoiTuongChinhSach, v_TuNgayDate, v_DenNgayDate)
        RETURNING ID INTO v_DoiTuongChinhSachCanBoID;
        v_ExportResult := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_DoiTuongChinhSachCanBoID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
