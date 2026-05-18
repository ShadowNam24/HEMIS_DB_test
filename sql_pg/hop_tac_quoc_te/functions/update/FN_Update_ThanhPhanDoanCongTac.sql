-- =============================================
-- Function: FN_Update_ThanhPhanDoanCongTac
-- Mô tả: Cập nhật thành phần đoàn công tác theo ID
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_ThanhPhanDoanCongTac(
    p_ID INT,
    p_MaVaiTroThamGia INT DEFAULT NULL,
    p_MaDoanCongTac VARCHAR(50) DEFAULT NULL,
    p_SoCCCD VARCHAR(20) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF p_ID IS NULL THEN
        RETURN QUERY SELECT 'ERROR|ID|ID không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF NOT EXISTS (SELECT 1 FROM ThanhPhanDoanCongTac WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'ERROR|ID|Không tìm thấy bản ghi'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK =====
    IF p_MaVaiTroThamGia IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_VaiTroThamGiaDoanCongTac WHERE Ma = p_MaVaiTroThamGia) THEN
        RETURN QUERY SELECT ('ERROR|MaVaiTroThamGia|Mã vai trò ''' || p_MaVaiTroThamGia || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_MaDoanCongTac IS NOT NULL AND TRIM(p_MaDoanCongTac) != '' THEN
        IF NOT EXISTS (SELECT 1 FROM DoanCongTac WHERE MaDoanCongTac = p_MaDoanCongTac) THEN
            RETURN QUERY SELECT ('ERROR|MaDoanCongTac|Mã đoàn công tác ''' || p_MaDoanCongTac || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;

    IF p_SoCCCD IS NOT NULL AND TRIM(p_SoCCCD) != '' THEN
        IF NOT EXISTS (SELECT 1 FROM CanBo WHERE SoCCCD = p_SoCCCD) THEN
            RETURN QUERY SELECT ('ERROR|SoCCCD|Cán bộ với CCCD ''' || p_SoCCCD || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;

    UPDATE ThanhPhanDoanCongTac SET
        MaVaiTroThamGia = COALESCE(p_MaVaiTroThamGia, MaVaiTroThamGia),
        MaDoanCongTac = COALESCE(p_MaDoanCongTac, MaDoanCongTac),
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
