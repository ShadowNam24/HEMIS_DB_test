-- =============================================
-- Function: FN_Import_TrinhDoTiengDanToc
-- Mô tả: Import trình độ tiếng dân tộc
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_TrinhDoTiengDanToc(
    p_HoVaTen VARCHAR(200),
    p_SoCCCD VARCHAR(20),
    p_MaTiengDanToc INT,
    p_MaKhungTrinhDo INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_CanBoID INT;
    v_HoVaTenDB VARCHAR(200);
    v_ExportResult VARCHAR(20);
    v_TrinhDoTiengDanTocID INT;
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
    
    IF EXISTS (SELECT 1 FROM TrinhDoTiengDanToc WHERE CanBoID = v_CanBoID AND MaTiengDanToc = p_MaTiengDanToc) THEN
        UPDATE TrinhDoTiengDanToc SET MaKhungTrinhDo = p_MaKhungTrinhDo, UpdatedAt = CURRENT_TIMESTAMP
        WHERE CanBoID = v_CanBoID AND MaTiengDanToc = p_MaTiengDanToc;
        
        SELECT ID INTO v_TrinhDoTiengDanTocID FROM TrinhDoTiengDanToc WHERE CanBoID = v_CanBoID AND MaTiengDanToc = p_MaTiengDanToc;
        v_ExportResult := 'UPDATED';
    ELSE
        INSERT INTO TrinhDoTiengDanToc (CanBoID, MaTiengDanToc, MaKhungTrinhDo)
        VALUES (v_CanBoID, p_MaTiengDanToc, p_MaKhungTrinhDo)
        RETURNING ID INTO v_TrinhDoTiengDanTocID;
        v_ExportResult := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_TrinhDoTiengDanTocID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
