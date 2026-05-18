-- =============================================
-- Function: FN_Update_GiangVienNuocNgoai
-- Mô tả: Cập nhật thông tin giảng viên nước ngoài theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_GiangVienNuocNgoai(
    p_GiangVienNuocNgoaiID INT,
    p_CanBoID INT DEFAULT NULL,
    p_CoQuanChuQuanNuocNgoai VARCHAR(500) DEFAULT NULL,
    p_MaNoiDungHoatDongTaiVN INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM GiangVienNuocNgoai WHERE ID = p_GiangVienNuocNgoaiID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    UPDATE GiangVienNuocNgoai SET
        CanBoID = COALESCE(p_CanBoID, CanBoID),
        CoQuanChuQuanNuocNgoai = COALESCE(p_CoQuanChuQuanNuocNgoai, CoQuanChuQuanNuocNgoai),
        MaNoiDungHoatDongTaiVN = COALESCE(p_MaNoiDungHoatDongTaiVN, MaNoiDungHoatDongTaiVN),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_GiangVienNuocNgoaiID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_GiangVienNuocNgoaiID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
