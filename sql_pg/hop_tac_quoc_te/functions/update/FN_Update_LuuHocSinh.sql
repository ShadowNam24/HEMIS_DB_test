-- =============================================
-- Function: FN_Update_LuuHocSinh
-- Mô tả: Cập nhật lưu học sinh theo ID
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_LuuHocSinh(
    p_ID INT,
    p_MaNguonKinhPhi INT DEFAULT NULL,
    p_MaLoaiLuuHocSinh INT DEFAULT NULL,
    p_SoCCCD VARCHAR(20) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF p_ID IS NULL THEN
        RETURN QUERY SELECT 'ERROR|ID|ID không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF NOT EXISTS (SELECT 1 FROM LuuHocSinh WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'ERROR|ID|Không tìm thấy bản ghi'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK =====
    IF p_MaNguonKinhPhi IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_NguonKinhPhiLuuHocSinh WHERE Ma = p_MaNguonKinhPhi) THEN
        RETURN QUERY SELECT ('ERROR|MaNguonKinhPhi|Mã nguồn kinh phí ''' || p_MaNguonKinhPhi || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaLoaiLuuHocSinh IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_LoaiLuuHocSinh WHERE Ma = p_MaLoaiLuuHocSinh) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiLuuHocSinh|Mã loại lưu học sinh ''' || p_MaLoaiLuuHocSinh || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_SoCCCD IS NOT NULL AND TRIM(p_SoCCCD) != '' THEN
        IF NOT EXISTS (SELECT 1 FROM NguoiHoc WHERE SoCCCD = p_SoCCCD) THEN
            RETURN QUERY SELECT ('ERROR|SoCCCD|Người học với CCCD ''' || p_SoCCCD || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;

    UPDATE LuuHocSinh SET
        MaNguonKinhPhi = COALESCE(p_MaNguonKinhPhi, MaNguonKinhPhi),
        MaLoaiLuuHocSinh = COALESCE(p_MaLoaiLuuHocSinh, MaLoaiLuuHocSinh),
        SoCCCD = COALESCE(p_SoCCCD, SoCCCD),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
