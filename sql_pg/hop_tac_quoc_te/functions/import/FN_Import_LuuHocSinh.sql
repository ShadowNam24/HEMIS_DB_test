-- =============================================
-- Function: FN_Import_LuuHocSinh
-- Mô tả: Import thông tin lưu học sinh/sinh viên nước ngoài
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_LuuHocSinh(
    p_MaNguoiHoc VARCHAR(20),
    p_MaNguonKinhPhi INT,
    p_MaLoaiLuuHocSinh INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ID INT;
    v_Result VARCHAR(50);
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaNguoiHoc IS NULL OR TRIM(p_MaNguoiHoc) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaNguoiHoc|Mã người học không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaNguonKinhPhi IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaNguonKinhPhi|Mã nguồn kinh phí không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaLoaiLuuHocSinh IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaLoaiLuuHocSinh|Mã loại lưu học sinh không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK =====
    IF NOT EXISTS (SELECT 1 FROM NguoiHoc WHERE SoCCCD = p_MaNguoiHoc) THEN
        RETURN QUERY SELECT ('ERROR|MaNguoiHoc|Không tìm thấy người học: ''' || p_MaNguoiHoc || '''')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF NOT EXISTS (SELECT 1 FROM DM_NguonKinhPhiLuuHocSinh WHERE Ma = p_MaNguonKinhPhi) THEN
        RETURN QUERY SELECT ('ERROR|MaNguonKinhPhi|Mã nguồn kinh phí ''' || p_MaNguonKinhPhi || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF NOT EXISTS (SELECT 1 FROM DM_LoaiLuuHocSinh WHERE Ma = p_MaLoaiLuuHocSinh) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiLuuHocSinh|Mã loại lưu học sinh ''' || p_MaLoaiLuuHocSinh || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM LuuHocSinh WHERE SoCCCD = p_MaNguoiHoc) THEN
        UPDATE LuuHocSinh SET
            MaNguonKinhPhi = p_MaNguonKinhPhi,
            MaLoaiLuuHocSinh = p_MaLoaiLuuHocSinh,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE SoCCCD = p_MaNguoiHoc;
        
        SELECT ID INTO v_ID FROM LuuHocSinh WHERE SoCCCD = p_MaNguoiHoc;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO LuuHocSinh (SoCCCD, MaNguonKinhPhi, MaLoaiLuuHocSinh)
        VALUES (p_MaNguoiHoc, p_MaNguonKinhPhi, p_MaLoaiLuuHocSinh)
        RETURNING ID INTO v_ID;
        v_Result := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_Result::VARCHAR(1000), v_ID;
EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
