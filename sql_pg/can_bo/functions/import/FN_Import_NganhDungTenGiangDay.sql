-- =============================================
-- Function: FN_Import_NganhDungTenGiangDay
-- Mô tả: Import ngành đứng tên giảng dạy
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_NganhDungTenGiangDay(
    p_HoVaTen VARCHAR(200),
    p_SoCCCD VARCHAR(20),
    p_MaNganhDaoTao VARCHAR(20),
    p_TrongSo DECIMAL(5,2)
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_CanBoID INT;
    v_HoVaTenDB VARCHAR(200);
    v_ExportResult VARCHAR(20);
    v_NganhDungTenGiangDayID INT;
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
    
    IF p_TrongSo <= 0 OR p_TrongSo > 100 THEN
        RETURN QUERY SELECT 'ERROR|TrongSo|Trọng số phải > 0 và <= 100'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF EXISTS (SELECT 1 FROM NganhDungTenGiangDay WHERE CanBoID = v_CanBoID AND MaNganhDaoTao = p_MaNganhDaoTao) THEN
        UPDATE NganhDungTenGiangDay SET TrongSo = p_TrongSo, UpdatedAt = CURRENT_TIMESTAMP
        WHERE CanBoID = v_CanBoID AND MaNganhDaoTao = p_MaNganhDaoTao;
        
        SELECT ID INTO v_NganhDungTenGiangDayID FROM NganhDungTenGiangDay WHERE CanBoID = v_CanBoID AND MaNganhDaoTao = p_MaNganhDaoTao;
        v_ExportResult := 'UPDATED';
    ELSE
        INSERT INTO NganhDungTenGiangDay (CanBoID, MaNganhDaoTao, TrongSo)
        VALUES (v_CanBoID, p_MaNganhDaoTao, p_TrongSo)
        RETURNING ID INTO v_NganhDungTenGiangDayID;
        v_ExportResult := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_NganhDungTenGiangDayID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
