-- =============================================
-- Function: FN_Import_ThiDuaKhenThuong
-- Mô tả: Import thông tin thi đua khen thưởng cơ sở giáo dục
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_ThiDuaKhenThuong(
    p_MaLoaiDanhHieu INT,
    p_DanhHieuKhenThuongID INT,
    p_SoQuyetDinhKhenThuong VARCHAR(100),
    p_MaPhuongThucKhenThuong INT,
    p_NamKhenThuong INT,
    p_MaCapKhenThuong INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_RecordID INT;
    v_Result VARCHAR(20);
BEGIN
    -- ===== VALIDATE REQUIRED FIELDS =====
    IF p_MaLoaiDanhHieu IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaLoaiDanhHieu|Mã loại danh hiệu không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_DanhHieuKhenThuongID IS NULL THEN
        RETURN QUERY SELECT 'ERROR|DanhHieuKhenThuongID|Danh hiệu khen thưởng không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_SoQuyetDinhKhenThuong IS NULL OR TRIM(p_SoQuyetDinhKhenThuong) = '' THEN
        RETURN QUERY SELECT 'ERROR|SoQuyetDinhKhenThuong|Số quyết định khen thưởng không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaPhuongThucKhenThuong IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaPhuongThucKhenThuong|Mã phương thức khen thưởng không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_NamKhenThuong IS NULL THEN
        RETURN QUERY SELECT 'ERROR|NamKhenThuong|Năm khen thưởng không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaCapKhenThuong IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaCapKhenThuong|Mã cấp khen thưởng không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FKs =====
    IF NOT EXISTS (SELECT 1 FROM DM_LoaiThiDuaGiaiThuong WHERE Ma = p_MaLoaiDanhHieu) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiDanhHieu|Mã loại danh hiệu ' || p_MaLoaiDanhHieu || ' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF NOT EXISTS (SELECT 1 FROM DM_ThiDuaGiaiThuongKhenThuong WHERE ID = p_DanhHieuKhenThuongID) THEN
        RETURN QUERY SELECT ('ERROR|DanhHieuKhenThuongID|Danh hiệu khen thưởng ID ' || p_DanhHieuKhenThuongID || ' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF NOT EXISTS (SELECT 1 FROM DM_PhuongThucKhenThuong WHERE Ma = p_MaPhuongThucKhenThuong) THEN
        RETURN QUERY SELECT ('ERROR|MaPhuongThucKhenThuong|Mã phương thức khen thưởng ' || p_MaPhuongThucKhenThuong || ' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF NOT EXISTS (SELECT 1 FROM DM_CapKhenThuong WHERE Ma = p_MaCapKhenThuong) THEN
        RETURN QUERY SELECT ('ERROR|MaCapKhenThuong|Mã cấp khen thưởng ' || p_MaCapKhenThuong || ' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== UPSERT LOGIC =====
    IF EXISTS (SELECT 1 FROM ThiDuaKhenThuong 
               WHERE SoQuyetDinhKhenThuong = p_SoQuyetDinhKhenThuong 
               AND NamKhenThuong = p_NamKhenThuong) THEN
        UPDATE ThiDuaKhenThuong SET
            MaLoaiDanhHieu = p_MaLoaiDanhHieu,
            DanhHieuKhenThuongID = p_DanhHieuKhenThuongID,
            MaPhuongThucKhenThuong = p_MaPhuongThucKhenThuong,
            MaCapKhenThuong = p_MaCapKhenThuong,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE SoQuyetDinhKhenThuong = p_SoQuyetDinhKhenThuong 
        AND NamKhenThuong = p_NamKhenThuong;
        
        SELECT ID INTO v_RecordID FROM ThiDuaKhenThuong 
        WHERE SoQuyetDinhKhenThuong = p_SoQuyetDinhKhenThuong 
        AND NamKhenThuong = p_NamKhenThuong;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO ThiDuaKhenThuong (
            MaLoaiDanhHieu, DanhHieuKhenThuongID, SoQuyetDinhKhenThuong,
            MaPhuongThucKhenThuong, NamKhenThuong, MaCapKhenThuong
        ) VALUES (
            p_MaLoaiDanhHieu, p_DanhHieuKhenThuongID, p_SoQuyetDinhKhenThuong,
            p_MaPhuongThucKhenThuong, p_NamKhenThuong, p_MaCapKhenThuong
        )
        RETURNING ID INTO v_RecordID;
        v_Result := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_Result::VARCHAR(1000), v_RecordID;
EXCEPTION
    WHEN unique_violation THEN
        RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
