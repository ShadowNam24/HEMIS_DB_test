-- =============================================
-- Function: FN_Import_ThanhPhanDoanCongTac
-- Mô tả: Import thông tin thành phần tham gia đoàn công tác
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_ThanhPhanDoanCongTac(
    p_MaDoanCongTac VARCHAR(50),
    p_MaCanBo VARCHAR(20),
    p_MaVaiTroThamGia INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ID INT;
    v_Result VARCHAR(50);
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaDoanCongTac IS NULL OR TRIM(p_MaDoanCongTac) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaDoanCongTac|Mã đoàn công tác không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaCanBo IS NULL OR TRIM(p_MaCanBo) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaCanBo|Mã cán bộ không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaVaiTroThamGia IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaVaiTroThamGia|Mã vai trò tham gia không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK =====
    IF NOT EXISTS (SELECT 1 FROM DoanCongTac WHERE MaDoanCongTac = p_MaDoanCongTac) THEN
        RETURN QUERY SELECT ('ERROR|MaDoanCongTac|Không tìm thấy đoàn công tác: ''' || p_MaDoanCongTac || '''')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF NOT EXISTS (SELECT 1 FROM CanBo WHERE SoCCCD = p_MaCanBo) THEN
        RETURN QUERY SELECT ('ERROR|MaCanBo|Không tìm thấy cán bộ: ''' || p_MaCanBo || '''')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF NOT EXISTS (SELECT 1 FROM DM_VaiTroThamGiaDoanCongTac WHERE Ma = p_MaVaiTroThamGia) THEN
        RETURN QUERY SELECT ('ERROR|MaVaiTroThamGia|Mã vai trò ''' || p_MaVaiTroThamGia || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM ThanhPhanDoanCongTac WHERE MaDoanCongTac = p_MaDoanCongTac AND SoCCCD = p_MaCanBo) THEN
        UPDATE ThanhPhanDoanCongTac SET
            MaVaiTroThamGia = p_MaVaiTroThamGia,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaDoanCongTac = p_MaDoanCongTac AND SoCCCD = p_MaCanBo;
        
        SELECT ID INTO v_ID FROM ThanhPhanDoanCongTac WHERE MaDoanCongTac = p_MaDoanCongTac AND SoCCCD = p_MaCanBo;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO ThanhPhanDoanCongTac (MaDoanCongTac, SoCCCD, MaVaiTroThamGia)
        VALUES (p_MaDoanCongTac, p_MaCanBo, p_MaVaiTroThamGia)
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
