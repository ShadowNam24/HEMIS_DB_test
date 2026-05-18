-- =============================================
-- Function: FN_Import_DanhGiaXepLoai
-- Mô tả: Import đánh giá xếp loại
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_DanhGiaXepLoai(
    p_HoVaTen VARCHAR(200),
    p_SoCCCD VARCHAR(20),
    p_MaDanhGia VARCHAR(10),
    p_NamDanhGia INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_CanBoID INT;
    v_HoVaTenDB VARCHAR(200);
    v_ExportResult VARCHAR(20);
    v_DanhGiaXepLoaiID INT;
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
    
    IF EXISTS (SELECT 1 FROM DanhGiaXepLoai WHERE CanBoID = v_CanBoID AND NamDanhGia = p_NamDanhGia) THEN
        UPDATE DanhGiaXepLoai SET MaDanhGia = p_MaDanhGia, UpdatedAt = CURRENT_TIMESTAMP
        WHERE CanBoID = v_CanBoID AND NamDanhGia = p_NamDanhGia;
        
        SELECT ID INTO v_DanhGiaXepLoaiID FROM DanhGiaXepLoai WHERE CanBoID = v_CanBoID AND NamDanhGia = p_NamDanhGia;
        v_ExportResult := 'UPDATED';
    ELSE
        INSERT INTO DanhGiaXepLoai (CanBoID, MaDanhGia, NamDanhGia)
        VALUES (v_CanBoID, p_MaDanhGia, p_NamDanhGia)
        RETURNING ID INTO v_DanhGiaXepLoaiID;
        v_ExportResult := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_DanhGiaXepLoaiID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
