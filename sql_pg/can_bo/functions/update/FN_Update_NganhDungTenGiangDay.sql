-- =============================================
-- Function: FN_Update_NganhDungTenGiangDay
-- Mô tả: Cập nhật thông tin ngành đứng tên giảng dạy theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_NganhDungTenGiangDay(
    p_NganhDungTenGiangDayID INT,
    p_CanBoID INT DEFAULT NULL,
    p_MaNganhDaoTao VARCHAR(20) DEFAULT NULL,
    p_TrongSo DECIMAL(5,2) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM NganhDungTenGiangDay WHERE ID = p_NganhDungTenGiangDayID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    UPDATE NganhDungTenGiangDay SET
        CanBoID = COALESCE(p_CanBoID, CanBoID),
        MaNganhDaoTao = COALESCE(p_MaNganhDaoTao, MaNganhDaoTao),
        TrongSo = COALESCE(p_TrongSo, TrongSo),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_NganhDungTenGiangDayID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_NganhDungTenGiangDayID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
