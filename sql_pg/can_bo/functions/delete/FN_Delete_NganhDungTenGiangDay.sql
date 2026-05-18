-- =============================================
-- Function: FN_Delete_NganhDungTenGiangDay
-- Mô tả: Xóa thông tin ngành đứng tên giảng dạy theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_NganhDungTenGiangDay(
    p_NganhDungTenGiangDayID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS(SELECT 1 FROM NganhDungTenGiangDay WHERE ID = p_NganhDungTenGiangDayID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM NganhDungTenGiangDay WHERE ID = p_NganhDungTenGiangDayID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_NganhDungTenGiangDayID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
