-- =============================================
-- Function: FN_Update_KhenThuong
-- Mô tả: Cập nhật thông tin khen thưởng theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_KhenThuong(
    p_KhenThuongID INT,
    p_NguoiHocID INT DEFAULT NULL,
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
    IF NOT EXISTS (SELECT 1 FROM KhenThuong WHERE ID = p_KhenThuongID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    UPDATE KhenThuong SET
        NguoiHocID = COALESCE(p_NguoiHocID, NguoiHocID),
        MaLoaiThiDuaGiaiThuong = COALESCE(p_MaLoaiThiDuaGiaiThuong, MaLoaiThiDuaGiaiThuong),
        MaThiDuaGiaiThuong = COALESCE(p_MaThiDuaGiaiThuong, MaThiDuaGiaiThuong),
        SoQDKhenThuong = COALESCE(p_SoQDKhenThuong, SoQDKhenThuong),
        MaPhuongThucKhenThuong = COALESCE(p_MaPhuongThucKhenThuong, MaPhuongThucKhenThuong),
        NamKhenThuong = COALESCE(p_NamKhenThuong, NamKhenThuong),
        MaCapKhenThuong = COALESCE(p_MaCapKhenThuong, MaCapKhenThuong),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_KhenThuongID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_KhenThuongID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
