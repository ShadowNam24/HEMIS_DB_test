-- =============================================
-- Function: FN_Import_KhenThuong
-- Mô tả: Import thông tin khen thưởng
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_KhenThuong(
    p_SoCCCD VARCHAR(20),
    p_MaLoaiThiDuaGiaiThuong INT,
    p_MaThiDuaGiaiThuong INT,
    p_NamKhenThuong INT,
    p_SoQDKhenThuong VARCHAR(100) DEFAULT NULL,
    p_MaPhuongThucKhenThuong INT DEFAULT NULL,
    p_MaCapKhenThuong INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NguoiHocID INT;
    v_KhenThuongID INT;
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_SoCCCD IS NULL OR TRIM(p_SoCCCD) = '' THEN
        RETURN QUERY SELECT 'ERROR|SoCCCD|Số CCCD không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaLoaiThiDuaGiaiThuong IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaLoaiThiDuaGiaiThuong|Mã loại thi đua giải thưởng không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaThiDuaGiaiThuong IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaThiDuaGiaiThuong|Mã thi đua giải thưởng không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_NamKhenThuong IS NULL THEN
        RETURN QUERY SELECT 'ERROR|NamKhenThuong|Năm khen thưởng không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: NguoiHoc =====
    SELECT ID INTO v_NguoiHocID FROM NguoiHoc WHERE SoCCCD = p_SoCCCD;
    IF v_NguoiHocID IS NULL THEN
        RETURN QUERY SELECT ('ERROR|SoCCCD|Không tìm thấy người học với CCCD: ''' || p_SoCCCD || '''')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: MaLoaiThiDuaGiaiThuong =====
    IF NOT EXISTS (SELECT 1 FROM DM_LoaiThiDuaGiaiThuong WHERE Ma = p_MaLoaiThiDuaGiaiThuong) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiThiDuaGiaiThuong|Mã loại ' || p_MaLoaiThiDuaGiaiThuong || ' không tồn tại trong DM_LoaiThiDuaGiaiThuong')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: MaThiDuaGiaiThuong =====
    IF NOT EXISTS (SELECT 1 FROM DM_ThiDuaGiaiThuongKhenThuong WHERE ID = p_MaThiDuaGiaiThuong) THEN
        RETURN QUERY SELECT ('ERROR|MaThiDuaGiaiThuong|ID thi đua giải thưởng ' || p_MaThiDuaGiaiThuong || ' không tồn tại trong DM_ThiDuaGiaiThuongKhenThuong')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: MaPhuongThucKhenThuong (optional) =====
    IF p_MaPhuongThucKhenThuong IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_PhuongThucKhenThuong WHERE Ma = p_MaPhuongThucKhenThuong) THEN
            RETURN QUERY SELECT ('ERROR|MaPhuongThucKhenThuong|Mã phương thức ' || p_MaPhuongThucKhenThuong || ' không tồn tại trong DM_PhuongThucKhenThuong')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    -- ===== VALIDATE FK: MaCapKhenThuong (optional) =====
    IF p_MaCapKhenThuong IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_CapKhenThuong WHERE Ma = p_MaCapKhenThuong) THEN
            RETURN QUERY SELECT ('ERROR|MaCapKhenThuong|Mã cấp khen thưởng ' || p_MaCapKhenThuong || ' không tồn tại trong DM_CapKhenThuong')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    -- ===== INSERT =====
    INSERT INTO KhenThuong (
        NguoiHocID, MaLoaiThiDuaGiaiThuong, MaThiDuaGiaiThuong, 
        SoQDKhenThuong, MaPhuongThucKhenThuong, NamKhenThuong, MaCapKhenThuong
    ) VALUES (
        v_NguoiHocID, p_MaLoaiThiDuaGiaiThuong, p_MaThiDuaGiaiThuong,
        p_SoQDKhenThuong, p_MaPhuongThucKhenThuong, p_NamKhenThuong, p_MaCapKhenThuong
    )
    RETURNING ID INTO v_KhenThuongID;
    
    RETURN QUERY SELECT 'INSERTED'::VARCHAR(1000), v_KhenThuongID;
EXCEPTION
    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
