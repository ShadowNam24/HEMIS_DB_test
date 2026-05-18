-- =============================================
-- Function: FN_Update_ThiDuaKhenThuong
-- Mô tả: Cập nhật thông tin thi đua khen thưởng theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_ThiDuaKhenThuong(
    p_ID INT,
    p_MaLoaiDanhHieu INT DEFAULT NULL,
    p_DanhHieuKhenThuongID INT DEFAULT NULL,
    p_SoQuyetDinhKhenThuong VARCHAR(100) DEFAULT NULL,
    p_MaPhuongThucKhenThuong INT DEFAULT NULL,
    p_NamKhenThuong INT DEFAULT NULL,
    p_MaCapKhenThuong INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM ThiDuaKhenThuong WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- Validate FKs
    IF p_MaLoaiDanhHieu IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_LoaiThiDuaGiaiThuong WHERE Ma = p_MaLoaiDanhHieu) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiDanhHieu|Mã loại danh hiệu ' || p_MaLoaiDanhHieu || ' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_DanhHieuKhenThuongID IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_ThiDuaGiaiThuongKhenThuong WHERE ID = p_DanhHieuKhenThuongID) THEN
        RETURN QUERY SELECT ('ERROR|DanhHieuKhenThuongID|Danh hiệu khen thưởng ID ' || p_DanhHieuKhenThuongID || ' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_MaPhuongThucKhenThuong IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_PhuongThucKhenThuong WHERE Ma = p_MaPhuongThucKhenThuong) THEN
        RETURN QUERY SELECT ('ERROR|MaPhuongThucKhenThuong|Mã phương thức khen thưởng ' || p_MaPhuongThucKhenThuong || ' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_MaCapKhenThuong IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_CapKhenThuong WHERE Ma = p_MaCapKhenThuong) THEN
        RETURN QUERY SELECT ('ERROR|MaCapKhenThuong|Mã cấp khen thưởng ' || p_MaCapKhenThuong || ' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    UPDATE ThiDuaKhenThuong SET
        MaLoaiDanhHieu = COALESCE(p_MaLoaiDanhHieu, MaLoaiDanhHieu),
        DanhHieuKhenThuongID = COALESCE(p_DanhHieuKhenThuongID, DanhHieuKhenThuongID),
        SoQuyetDinhKhenThuong = COALESCE(p_SoQuyetDinhKhenThuong, SoQuyetDinhKhenThuong),
        MaPhuongThucKhenThuong = COALESCE(p_MaPhuongThucKhenThuong, MaPhuongThucKhenThuong),
        NamKhenThuong = COALESCE(p_NamKhenThuong, NamKhenThuong),
        MaCapKhenThuong = COALESCE(p_MaCapKhenThuong, MaCapKhenThuong),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
