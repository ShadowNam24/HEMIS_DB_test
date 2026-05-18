-- =============================================
-- Function: FN_Update_KhenThuongCanBo
-- Mô tả: Cập nhật thông tin khen thưởng cán bộ theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_KhenThuongCanBo(
    p_KhenThuongCanBoID INT,
    p_CanBoID INT DEFAULT NULL,
    p_MaLoaiThiDuaGiaiThuong INT DEFAULT NULL,
    p_MaThiDuaGiaiThuong INT DEFAULT NULL,
    p_SoQDKhenThuong VARCHAR(100) DEFAULT NULL,
    p_MaPhuongThucKhenThuong INT DEFAULT NULL,
    p_NamKhenThuong INT DEFAULT NULL,
    p_MaCapKhenThuong INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM KhenThuongCanBo WHERE ID = p_KhenThuongCanBoID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    UPDATE KhenThuongCanBo SET
        CanBoID = COALESCE(p_CanBoID, CanBoID),
        MaLoaiThiDuaGiaiThuong = COALESCE(p_MaLoaiThiDuaGiaiThuong, MaLoaiThiDuaGiaiThuong),
        MaThiDuaGiaiThuong = COALESCE(p_MaThiDuaGiaiThuong, MaThiDuaGiaiThuong),
        SoQDKhenThuong = COALESCE(p_SoQDKhenThuong, SoQDKhenThuong),
        MaPhuongThucKhenThuong = COALESCE(p_MaPhuongThucKhenThuong, MaPhuongThucKhenThuong),
        NamKhenThuong = COALESCE(p_NamKhenThuong, NamKhenThuong),
        MaCapKhenThuong = COALESCE(p_MaCapKhenThuong, MaCapKhenThuong),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_KhenThuongCanBoID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_KhenThuongCanBoID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
